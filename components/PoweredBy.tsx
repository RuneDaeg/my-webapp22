// 저작자 표시(attribution). 이 앱의 모든 화면 하단에 노출된다.
// [중요] LICENSE(저작자 표시 필수) 조건에 따라, 이 앱을 복제·수정·재배포할 때에도
// 아래 "powered by 여광재(온양고등학교)" 표시는 제거하지 말고 그대로 유지해야 한다.
export function PoweredBy() {
  return (
    <footer className="border-t border-gray-200 bg-white py-3 text-center text-xs text-gray-400">
      powered by <span className="font-medium text-gray-500">여광재(온양고등학교)</span>
    </footer>
  );
}
