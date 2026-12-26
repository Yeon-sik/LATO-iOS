/// Text shared between Settings and the public release documents.
const purposeNotice =
    'LATO는 수면 습관을 기록하고 돌아보는 일지입니다. 의료기기가 아니며 질병을 진단·치료·예방하지 않습니다. '
    '의학적 조언이나 진단, 치료가 필요하면 의료 전문가와 상담하세요.';

const supportNotice =
    '문의할 때는 앱 버전, 기기 종류, 문제를 재현하는 순서만 알려 주세요. '
    '수면 기록, 화면 캡처, 백업 파일은 보내지 마세요.';

List<({String title, String body})> privacySections({
  required bool apple,
  required bool android,
  bool personal = false,
}) => [
  (
    title: '기록과 보관',
    body:
        '계정 없이 수면 시각, 작성 중인 일지, 선택한 복용·휴대폰 종료 시각, 체감, 메모, 목표와 루틴을 이 기기에 저장합니다. '
        '기록에 따라 주간 회고와 기간별 비교를 표시합니다. 기록은 직접 삭제할 때까지 앱에 남습니다.',
  ),
  if (apple)
    (
      title: 'iPhone과 Apple 건강',
      body:
          '연결을 선택하면 HealthKit에서 수면 단계와 시각, 출처, 기록 ID를 읽어 기기에 사본을 저장합니다. '
          '읽기 없이도 일지를 쓸 수 있습니다. 자동 가져오기를 중지해도 사본은 남습니다. '
          'Apple 건강에서 권한을 변경할 수 있고, LATO에서 사본을 지워도 Apple 건강의 원본은 유지됩니다.',
    ),
  if (android)
    (
      title: 'Android와 Health Connect',
      body:
          'Android 14 이상에서 직접 연결하면 Health Connect에 공유된 수면 단계와 시각, 출처 및 기록 ID를 읽어서 이 기기에 저장합니다. '
          '원본을 변경하지 않으며 권한 없이도 수동으로 기록할 수 있습니다. Health Connect에서 읽기 권한을 바꿀 수 있습니다. '
          '자동 가져오기를 중지해도 가져온 사본은 기기에 남습니다.',
    ),
  if (android)
    (
      title: 'Android 아침 알림',
      body:
          '알림을 켜면 선택한 시각을 기기에 보관하고 매일 기록을 안내합니다. '
          '알림 권한은 선택 사항입니다. LATO 설정에서 알림을 끄면 시각과 예약을 지웁니다.',
    ),
  (
    title: '선택한 사용지표',
    body:
        '기본값은 꺼짐입니다. 켜면 참여 후 경과 일수, 기상 기록과 체감 입력의 시도·완료 및 소요시간, '
        '회고와 근거 날짜 열람, 결정 저장 내역을 기기에 기록합니다. 설정에서 끄면 누적 지표를 삭제합니다.',
  ),
  if (personal)
    (
      title: '개인용 연동',
      body: '기록 변경 사항을 전송 대기 목록에 보관합니다. GitHub에 연결한 뒤 직접 검토하고 푸시한 기록은 해당 저장소에 전송됩니다.',
    )
  else
    (
      title: '데이터 전송',
      body: '공개판은 일지와 사용지표를 개발자 서버에 자동 전송하지 않습니다. 건강 기록을 광고나 추적에 사용하지 않습니다.',
    ),
  (
    title: '파일과 삭제',
    body:
        '기록 또는 사용 요약을 내보낼 때 선택한 저장 위치로 암호화되지 않은 파일을 전달합니다. '
        '클라우드를 선택하면 해당 서비스의 정책이 적용됩니다. 복원할 때 직접 선택한 JSON을 읽습니다. '
        '설정의 LATO 전체 기록 삭제로 로컬 기록과 사용지표를 지울 수 있습니다. '
        '외부에 저장하거나 전송한 사본은 각 저장 위치에서 별도로 삭제하세요.',
  ),
];

class StoreInfo {
  const StoreInfo({
    required this.operatorName,
    required this.policyUrl,
    required this.supportUrl,
    required this.email,
    required this.retention,
    required this.effectiveDate,
  });

  final String operatorName;
  final String policyUrl;
  final String supportUrl;
  final String email;
  final String retention;
  final String effectiveDate;
}
