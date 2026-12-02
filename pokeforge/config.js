/* PokeForge 계정(아이디·비밀번호 로그인) 서버 설정
   ACCOUNT_SETUP.md 의 순서대로 Supabase 프로젝트를 만든 뒤, 아래 두 값을 채우면 로그인/회원가입이 켜집니다.
   - supabaseUrl      : Project URL        (예: https://abcdefgh.supabase.co)
   - supabaseAnonKey  : anon public 키     (공개되어도 되는 키입니다. 보안은 DB의 행 단위 보안(RLS)이 맡습니다)
   service_role 키는 절대 여기에 넣지 마세요. */
window.POKEFORGE_CONFIG={
  supabaseUrl:'https://kebcriccdycubwerlyvp.supabase.co',
  supabaseAnonKey:'sb_publishable_40QayfMkKh11XWG8r75a-g_QAhIkcoz'
};
