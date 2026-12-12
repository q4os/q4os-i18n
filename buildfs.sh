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
#remove calamares files
find . -name calamares-debian.mo -execdir rm '{}' \;
#remove q4os-shortcuts files
find . -name q4os-shortcuts.mo -execdir rm '{}' \;
#remove update-manager/um_config files - q4os-updater-common now compiles
#and ships these itself (same install path), so this package must never
#produce them too. The .po sources stay in q4os-tools/ so volunteers can
#keep translating them here with the rest - only the generated .mo output
#is dropped before packaging.
find . -name update-manager.mo -execdir rm '{}' \;
find . -name um_config.mo -execdir rm '{}' \;
#remove cpuqinfo files - q4os-cpuq-common now compiles and ships this itself
#(same install path, /usr/share/locale), so this package must never produce it
#too. The .po sources stay in q4os-tools/ so volunteers can keep translating
#them here with the rest - only the generated .mo output is dropped before
#packaging, exactly as for update-manager/um_config above.
find . -name cpuqinfo.mo -execdir rm '{}' \;
#remove q4os-screenscaler files - q4os-screenscaler now compiles and ships
#this itself (same install path), so this package must never produce it
#too. The .po source stays in q4os-tools/ so volunteers can keep
#translating it here with the rest - only the generated .mo output is
#dropped before packaging. Catalog domain is q4os_screenscaler (matches
#the TDEInstance name in kcm/kcmmodule.cpp), not the source/package name.
find . -name q4os_screenscaler.mo -execdir rm '{}' \;
#remove lookswitcher-trinity files - lookswitcher-trinity now compiles
#and ships this itself (same install path), so this package must never
#produce it too. The .po source stays in q4os-tools/ so volunteers can
#keep translating it here with the rest - only the generated .mo output
#is dropped before packaging. Catalog domain is q4os_lookswitcher
#(matches the TDEInstance name in src/kcmmodule.cpp), not the source
#package name.
find . -name q4os_lookswitcher.mo -execdir rm '{}' \;
#remove desktop-profiler files - q4os-sw-profiler-common now compiles and
#ships this itself (in /usr/share/locale, and the same /opt/trinity/share/locale
#path this package used as symlinks), so this package must never produce it
#too. The .po sources stay in q4os-tools/ so volunteers can keep translating
#them here with the rest - only the generated .mo output is dropped before
#packaging, exactly as for cpuqinfo above.
find . -name desktop-profiler.mo -execdir rm '{}' \;
#remove q4os-kicker files - the catalog is tdebase's (q4os_tde_patches/tdebase/q4os_kicker_po,
#shipped in kicker-trinity under /opt/trinity/share/locale), so this package must never produce it
#too. Its .po sources are mirrored in q4os-tools/ for the volunteers only.
find . -name q4os-kicker.mo -execdir rm '{}' \;
#remove appsetup2 files - q4os-setup-common now compiles and ships this itself
#(in /usr/share/locale, and the same /opt/trinity/share/locale path this package
#used as symlinks), so this package must never produce it too. The .po sources
#stay in q4os-tools/ so volunteers can keep translating them here with the rest -
#only the generated .mo output is dropped before packaging, exactly as for
#desktop-profiler above.
find . -name appsetup2.mo -execdir rm '{}' \;
#remove q4os-base files - q4os-base now compiles and ships this itself (same
#install path, /usr/share/locale), so this package must never produce it too.
#The .po sources stay in q4os-tools/ so volunteers can keep translating them
#here with the rest - only the generated .mo output is dropped before packaging.
find . -name q4os-base.mo -execdir rm '{}' \;
#remove wificonnect files - the catalog is q4os-wificonnect-common's, it was
#never shipped from here; its .po sources are mirrored in q4os-tools/ for the
#volunteers only.
find . -name wificonnect.mo -execdir rm '{}' \;
#remove q4os-account files - the catalog is q4os-account-common's (a151, 2026-12-10), it was
#never shipped from here; its .po sources are mirrored in q4os-tools/ for the volunteers only.
find . -name q4os-account.mo -execdir rm '{}' \;
#remove winsetup files - the catalog is q4os-winsetup's (b02_build_winsetup/po_q4os, a182, 2026-12-12),
#compiled into the Windows installer; its .po sources are mirrored in q4os-tools/ for the volunteers only.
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
#rm he/LC_MESSAGES/software-centre.mo - the domain is q4os-swcentre-common's now (complete in he too)
#rm he/LC_MESSAGES/appsetup2.mo - the domain is q4os-setup-common's now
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
    #welcome-screen.mo is q4os-welcome-common's now (same /usr/share/locale path, plus the
    #/opt/trinity symlinks TDE needs) - dropped here, the .po sources stay for volunteers
    rm -f $CFDIR/LC_MESSAGES/welcome-screen.mo
    #software-centre.mo is q4os-swcentre-common's now, the same way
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
