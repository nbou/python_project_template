####################################################################################################### Script to generate new project. Open as new project in pycharm to generate conda env

PROJ=$HOME/OneDrive\ -\ Australian\ Institute\ of\ Marine\ Science/Projects
YEAR="$(date '+%Y')"
MONTH="$(date '+%m')"
YEARDIR="$PROJ/$YEAR" 

PROJNAME=$1

TEMPLATEDIR=""$PROJ"/python_project_template"

PROJDIR="$YEARDIR/$MONTH-$PROJNAME"
echo $PROJDIR

read -p 'Enter project description: ' DESC

# make the new project dir and copy over files from the template
mkdir "$PROJDIR"

cp -r "$TEMPLATEDIR"/* "$PROJDIR"

# add project name into pyproject file
sed -i -e "s/project_name_placeholder/$PROJNAME/g" "$PROJDIR/pyproject.toml"

# add description into pyproject file
sed -i -e "s/description_placeholder/$DESC/g" "$PROJDIR/pyproject.toml"

# make main project module dir
mkdir "$PROJDIR/src/$PROJNAME"
touch "$PROJDIR/src/$PROJNAME/__init__.py"
touch "$PROJDIR/src/$PROJNAME/src.py"

printf "Created new project in %s. Open as new project in PyCharm to create conda env etc.\n" "$PROJDIR"


