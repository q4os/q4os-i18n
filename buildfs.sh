#!/bin/sh

cd $( dirname $0 )
THIS_SCRIPT_DIR="$( pwd )"
SRCDIR="$THIS_SCRIPT_DIR/q4os-tools/"
BUILDDIR1="$THIS_SCRIPT_DIR/debian/q4os-i18n"
BUILDDIR2="/tmp/.wkgh18nbuild2"
rm -rf $BUILDDIR1/ $BUILDDIR2/
# echo $BUILDDIR1

cd $SRCDIR

#for CFDIR in *
for CFDIR in cs de fr he hu it ja pl pt pt_BR ru nl es es_AR ; do
  if [ -d "$CFDIR" ] ; then
    echo "Processing-1 $CFDIR"
    cd $CFDIR
    find . -name \*.po -execdir sh -c 'msgfmt "$0" -o `basename $0 .po`.mo' '{}' \; #--use-fuzzy
    cd ..
    mkdir -p $BUILDDIR1/$CFDIR/LC_MESSAGES
    mv $CFDIR/*.mo $BUILDDIR1/$CFDIR/LC_MESSAGES/
    # cp $CFDIR/*.po $BUILDDIR1/$CFDIR/LC_MESSAGES/
  fi
done

cd $BUILDDIR1/
#each catalog is compiled and shipped by the package it belongs to, see README.md;
#the sources are here for the translators only, drop the compiled files
find . -name calamares-debian.mo -execdir rm '{}' \;
find . -name q4os-shortcuts.mo -execdir rm '{}' \;
find . -name update-manager.mo -execdir rm '{}' \;
find . -name um_config.mo -execdir rm '{}' \;
find . -name cpuqinfo.mo -execdir rm '{}' \;
find . -name q4os_screenscaler.mo -execdir rm '{}' \;
find . -name q4os_lookswitcher.mo -execdir rm '{}' \;
find . -name desktop-profiler.mo -execdir rm '{}' \;
find . -name q4os-kicker.mo -execdir rm '{}' \;
find . -name appsetup2.mo -execdir rm '{}' \;
find . -name q4os-base.mo -execdir rm '{}' \;
find . -name wificonnect.mo -execdir rm '{}' \;
find . -name q4os-account.mo -execdir rm '{}' \;
find . -name winsetup.mo -execdir rm '{}' \;

#remove untranslated files - 1
cd $BUILDDIR1/
for CFDIR in * ; do
  if [ -d "$CFDIR" ] ; then
    echo "Processing-2 $CFDIR"
    cd $CFDIR
    #find . -name update-manager.mo -execdir rm '{}' \;
    #find . -name appsetup2.mo -execdir rm '{}' \;
    cd ..
  fi
done

#remove untranslated files - 2, as not translated yet
echo "Processing-3"
# rm ja/LC_MESSAGES/software-centre.mo
# rm ja/LC_MESSAGES/appsetup2.mo

echo "Processing-4"
mkdir pt_PT/
rsync -a --ignore-existing pt/* pt_PT/
mkdir de_DE/
rsync -a --ignore-existing de/* de_DE/
mkdir de_AT/
rsync -a --ignore-existing de/* de_AT/
mkdir de_CH/
rsync -a --ignore-existing de/* de_CH/
# mkdir pt_BR/
# rsync -a --ignore-existing pt/* pt_BR/
# mkdir es_AR/
# rsync -a --ignore-existing es/* es_AR/

echo "Building filesystem"
cd $BUILDDIR1/
for CFDIR in * ; do
  if [ -d "$CFDIR" ] ; then
    echo "Copying > $CFDIR"
    mkdir -p $BUILDDIR2/usr/share/locale/$CFDIR/LC_MESSAGES/
    mkdir -p $BUILDDIR2/opt/trinity/share/locale/$CFDIR/LC_MESSAGES/
    #shipped by q4os-welcome-common
    rm -f $CFDIR/LC_MESSAGES/welcome-screen.mo
    #shipped by q4os-swcentre-common
    rm -f $CFDIR/LC_MESSAGES/software-centre.mo
    cp -r $CFDIR/LC_MESSAGES $BUILDDIR2/opt/trinity/share/locale/$CFDIR/
    rm -r $CFDIR
  fi
done
cd ../
rm -r $BUILDDIR1
mv $BUILDDIR2 $BUILDDIR1
#every catalog is compiled and shipped by its own package now: nothing is left
#to install, drop the empty locale directories
find $BUILDDIR1 -mindepth 1 -type d -empty -delete
