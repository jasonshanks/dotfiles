# A fish compatible version of Raycast Extension quick checkout script.
# Customised to name the repo locally as the branch name and place it alongside any existing dev versions.
function rcpr --argument-names branch ext
    set -l fork https://github.com/mattiacolombomc/raycast-extensions.git
    set -l dest ~/Development/raycast-extensions/$branch
    git clone -n --depth=1 --filter=tree:0 -b $branch $fork $dest
    and cd $dest
    and git sparse-checkout set --no-cone "extensions/$ext"
    and git checkout
    and cd "extensions/$ext"
    and npm install
    and npm run dev
end
