Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCD5606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 13:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NCf+qF47;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=JiiFL7rv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20C7161778;
	Thu,  3 Dec 2026 13:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S51Ds88iNV8H; Thu,  3 Dec 2026 13:20:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 713F6617BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796304007;
	b=jCJNhzzDaZZ+jJwHu8TqX2tZHySMC/07bj1EF4982d3qz9GNzLgW80QPp1i0sf1ZcBrP
	 DiXG9IEPL41BFY0I1k60Jns6bHayaiuIgdaMIcjJo6szF3nVxA63FUET7vxKdHBVXVOmG
	 9YyuSWW1B2dVMXUIlpi18KC0/shEsS6ERBxpIoOO8e/pLTKoN19TAb3Mpwoa6SGi5zfH1
	 3E+cfsiSf9wJjJzRFhHTe9Kbm0e/nW5sIQ1f5uvDpeLjqsu6nMPBeLBgdF9qx22bjQ45F
	 1i4X6YkHyNlmIYX1UWWYlK0qhwrkxdj+U+h0FM0J0PjUu+lN0YVY3Ct620eQtaYCKPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796304007;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cvr4rbCOkWxOHqXOfFAmMuT69Ch/Im2Zsqrh4cJAxKs=;
	b=ZxWcBGvBYk3+SsWlizdJYBcikTGNLaH/a+HFTPMSbCxkG4xvfpg0OqblNioPpV7fZTq/
	 SdSI/LDzUJq4g1R2xYZ2sbnCEjJgfLPQ9tD4oBnYGDzA09vljgnvXCZZEt8nfYLe83w/3
	 ZV807aiYVphD/ioj1c4lvqua1GuKJ+tqtMAO5AdKRCSuT/s3t4FZtjMX5DMxcmPy9sRFy
	 iE0xNUe+Fznfw9Nf6DHYQKXZ0Cl65KVyJte1SlgM6EDC9nhJlp70Hb/9/e6m89BnD7slc
	 px60lktBjM0A4L6wNY3VhktNWLM7jkJCBchNCAvkBrwIc+elQHt8H7koUe66tJ9Y+xw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796304007;
	bh=cvr4rbCOkWxOHqXOfFAmMuT69Ch/Im2Zsqrh4cJAxKs=;
	h=Date:To:Cc:From:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NCf+qF47jCmiBZauDIPtrLOeUzxnx0duH6adTNCwLFwS7zWLUwmPU5R8w4R3AeM+3
	 808d2MaYps6evHTSo1xHLxkrHvzKveqY8VCddSUUgbEH+l9rQ/r21JSPfR1VVBSVQr
	 boursepqlNxjBg69N+PZPbH27y32RPSS4oCH5DlL2qkRixplcoTX38JRmOMDghrCi4
	 dV0WlcC84K/Ccgac8bsLBBmRWfxSPKLDxaOkyCYNWfaHhAF4SBxCp/4SKRleOC3SoT
	 R+Z7/+bPf6dGc2x7eypadkBr8fuE05ykqmL6g5/WIkAqrlIYUqjOhqHG8biFya3hMF
	 Xt2DB22j5Clhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 713F6617BB;
	Thu,  3 Dec 2026 13:20:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A0BB696F
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:51:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 92A7B40A3F
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q2itBTw6Ke6F for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 10:51:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 468FB40A3B
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=michael.lawnick@nokia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256
 header.s=selector1 header.b=JiiFL7rv
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 468FB40A3B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cvr4rbCOkWxOHqXOfFAmMuT69Ch/Im2Zsqrh4cJAxKs=;
 b=JiiFL7rvB6BGPccDN9ckMSIPNN5SHVPmHklEKzKnxrwH9RDsFE7/YoXY2f8nUYxWYSb+PQYu+2umVNbtQQ79MQ/XiTrM5+qmTDYO5PCiIO9gazacWDT5TuHFHTuV27H9JES1+jc77TEhG6zFlRUS7M4iRzpF7Xk1bLy3cJ+3As34InlItK/4PLdR0eudyRDytOURuGTHzbuSBZtDvQPGsgQfU5p+Z2Z+C+zlZGaXCwNSd/5LnoBNQS9fb3XmaTzW01NekBesMtK+G9PaDcEd+2SNCKKfnZqbcB4Bk6A/6wk/hrSfzU4mG62LEbj3ytFEMDGJkd/68pgsk3Zc5TqJWw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from GV2PR07MB994642.eurprd07.prod.outlook.com
 (2603:10a6:150:388::14) by GV4PR07MB10289.eurprd07.prod.outlook.com with HTTP
 via P2P; Thu, 3 Dec 2026 10:51:01 +0000
Received: from GV2PR07MB994642.eurprd07.prod.outlook.com
 ([fe80::e37f:9c65:cfae:2963]) by GV2PR07MB994642.eurprd07.prod.outlook.com
 ([fe80::e37f:9c65:cfae:2963%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:51:00 +0000
Message-ID: <a898b98a-10e4-435b-a9ba-7e4955f3529c@nokia.com>
Date: Thu, 3 Dec 2026 11:50:58 +0100
User-Agent: Mozilla Thunderbird
Content-Language: en-GB
To: u-boot@lists.u-boot-project.org
Cc: heinrich.schuchardt@canonical.com
From: Michael Lawnick <michael.lawnick@nokia.com>
Subject: EFI support for ubifs?
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0173.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9f::8) To GV2PR07MB994642.eurprd07.prod.outlook.com
 (2603:10a6:150:388::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2PR07MB994642:EE_|GV4PR07MB10289:EE_
X-MS-PublicTrafficType: Email
client-request-id: a0f586ce-5672-480b-a36c-7cfed6e9abae
request-id: 9e066e77-f2c0-45b0-9c84-08df512b51c9
X-MS-Office365-Filtering-Correlation-Id: 9e066e77-f2c0-45b0-9c84-08df512b51c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|261009223027099003|3023799007|18002099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: Y2TMEtZu2fuXhnOlMGmpBBOM6h0n01Bap9qwdMiLUW9AeOAGUpEK3H5CZL3DjeaqwfCiwVK68Djvj2eH7J6b09JgQhTfkvyILem/VnsivlIrXaiuIhVkqnIxT5/kcjcYLk9fLlFLMi9SGWkuv7zr2aTTJt4k+siLPLxTqtoyWyRn1bfoGyMSITppOhkQfZHKfBVkVWJQ40hcatBEwCBxAzlzhvSGYoA0IhWAqpJ9NYJ94Cb0x2qVM9TJXRgjl8tO6hjkhOziRGEUCJItBnKLx0XLep8OcPRTiiLyt8GsVcYJR94V4L1Qb7WQyCJdFNO3l+cH+eGzGb+r5w+1/VAr90Ud9jjSs6WbvsaR7bjGv++00Hsd+FnEu17KI7N/5qbPJJ8kJu5bZobiAmdGNzriQmYfFamCXnCCjmXWFKRiQW7cupgTK/OdaFk9fzk8gEbRcChtQb4iTDcIAdPhULpcNqIhvWRB5iDsx2vUk4C2ryzC0krnXkaGRFOlOvQe/gn44g2C/902BxiwbhRLzRD0AEJJwG3l0U3P3FrtTXQxooiiTbuVSE3IO/yEh3azvH8pK3B36RHSY/kK8pGGO+rfqZKBGw+edRS/Dc03Osrj5YekY0lWuYQx0lmHkpgd28HvmjhjBuzyieUuiY4Giz5JiA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(261009223027099003)(3023799007)(18002099003)(56012099006)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c1lGbEcrR3VVeVppa2M5WW5YbUt3V1lsb3drMjRhYXR5eVR1YlpoZ2pDaGw4?=
 =?utf-8?B?V3FZUmJLLzFTTlZNTHlOUGFQSlpwcEhEa29ZNDhWQlhJK0pCVmNEWEcrdjIz?=
 =?utf-8?B?Sml5bENlMzFiTWxSN3VUWldLZCtiTnNLVUk4RC9uZFpWOHFLVzZaOXlnajB2?=
 =?utf-8?B?QWpCTUFlcFVXU3FYZ2RGVXFZQTIzSlB4MjlKbDZCUDJRUXRSQ0s3WDNDSDNU?=
 =?utf-8?B?bTdmdmZheG1YNXppWU1nM0xGQjlCL1hiRWJiaTk4VkVudVVvZFhrUkF2RFJM?=
 =?utf-8?B?UlRzVjJoTVZmS2U5azJJTjRuOUY0QkJYZUVmY0Z6UnlYWWJERnh0SjVXaXJa?=
 =?utf-8?B?clhGcGdoY204ODB1bUZnQzlHZlVBSk1hRXNaY3JSQUlUUzA4eFV1aEtDMytH?=
 =?utf-8?B?bmZITmhnUlFOUmJDTkpkcWhzbGtRWTgzYXlUQm1nN3N1eUpQT2ZsK1M1SjJs?=
 =?utf-8?B?SnIwUkhEdkh0MCthYzg2bjlUL1Ixb1h3MTNqYy8vYUJUQjlCcW9YclAyenhR?=
 =?utf-8?B?blhsTkwrK1ZWUFhiSFRRd1Z0dEdwZ3hzNjNyKzBlZ0FSS0M2QXppNWZCUjdW?=
 =?utf-8?B?UnEvRTZ3L0h3S2MxVyt2YjY2anFUOGU1cCthaTM4TmFaVjBUZk1aOHVJN2s3?=
 =?utf-8?B?RFI2ZlVkblY5NmxzY2hRTEhSZlNVTDFFWklYcXR2ME85b090NEwrWmNTYy9j?=
 =?utf-8?B?enRrNVRYNU1TSmsvL0haakVFZlNSQXFUVkpscC91d0g2Mm5kWmhxTEwwRXV1?=
 =?utf-8?B?VmlZNjZJcS9wdlZxZGhBK0JtcnhDK3I2N1JYZ1lnY3Y3NFJteWZYSkFUN0E1?=
 =?utf-8?B?UUhUaXlBenhwODJzM0w1NUlPSkFaTzVHYUsveWJCN29rSlhlSWQ3MU5vVmwr?=
 =?utf-8?B?R1NzWldPS3NLME0xMDJSaXZuejd1Z1hhWmdvV00rWEtVOW9vYkZIS1hvQkd4?=
 =?utf-8?B?UndKeklOY2pRaTJ0NjVDLzNiNDlPK3czVXcycEt1ZjdLYkNJblVPeklLWU1a?=
 =?utf-8?B?cWMrVHZTV2lDSmk0dCtTbW9SeG9DSGVXeVlaMTdIM0RJbjVtRXdZR0JzU2Qr?=
 =?utf-8?B?L0dickFhNTlIWGFBM1V1NURTT0dkRTUzUFd5VmJSckN2eFBvS2JFNkRnR0Jh?=
 =?utf-8?B?ZElsdDVxNlYvZi9vNGtGWE1PcU4vZ0xKdEdBSEE2eTc2UDF5bTJPMHpuMi80?=
 =?utf-8?B?eDdrV3pQTlZCWGx4eTBBMTVYb2pTTlQ3SXFnblBYTFlPcFFQakRxbVBLWmY4?=
 =?utf-8?B?eDN4b0dXWnZlMEhlMnFWMUFyYzhZYURKcGRtVGJQUVVHc0RnR3h1ZmlGOEhH?=
 =?utf-8?B?RVpPKzdMYTNHbFRkdExSSVBSdlhSRGxwNU9DOUVwWStlTEFZTVh6djB2eWhN?=
 =?utf-8?B?T1lXOS8rQzk2enZlV3ZuYnV2QStOcVFaNlREaDNCUjNOT3BIL01rV0hseUxE?=
 =?utf-8?B?R3JvUEpFMnN3cEw3TkFQSTZQSGVRMXZ5K09WcE9PVEVPaE5Jd1p6ckRMU0l5?=
 =?utf-8?B?T1RpdytNY05WcGJBYlRQWnJUR3B5MGkrNGdJUU1yTU1pSEQ4bE9EZHhsK3Q5?=
 =?utf-8?B?dWpUMXZUb25WN05UOUpGZENVMDFqYnVpTFVObWc5RmVGQncrWWdrLzEwTUhQ?=
 =?utf-8?B?cGxJNVd1b3pjbE5ETGhmSXltSWhhZmkwZFR6SXNyWFFCTE5BcDJ5cXpSZFJS?=
 =?utf-8?B?dGZKenBvVGh1S1NNS1pUcDlQcFVjeE5kc0hQTVRXWjlQMldWYkhya3VQRWp3?=
 =?utf-8?B?L3NObXdCeWNqalV0Y3BWbXAwZlEwZURXQU5NSDdUbFpDajJRZURJdXQwSUps?=
 =?utf-8?B?UE84QWc4Q1RxaTkzN2Y4Um5lcWc4b3Aybjc1OEQxSHJoSm5WS3EwOWpRUGFp?=
 =?utf-8?B?T1hvUnVZOTd1YXd4SWwxSjF0REJURUliSjlCSHZuMFFoNFZabkZZSE9yZ1hv?=
 =?utf-8?B?Vk1nWEx1WTdkQnFJSU1yd3g0dmMxNm9KcUcvblRDb1d4bjR3WVlmR0NjTnFR?=
 =?utf-8?B?b1RRQ1NCSXVxY0JVeFZtdm5tcjJnbDJTOU5wQ1VGVnJxdXRhS0ZuWDNtVHFH?=
 =?utf-8?B?Q3VxWkIxVTAwQnJwVDZDcm5uckFjL2FpNThsL1oxYnBrZDJkYnF1czFzYlJR?=
 =?utf-8?B?NDQwM1lBZXVyNStzZW5CRU54Q2JvUGpvM0tLbUZBUDdFVXJHTDBEUkxNV3pC?=
 =?utf-8?B?UEZzd0dpOGdRK1kvaXcyakFHSXM0am5pdFpzQ0hWUlBMME5aajdYWDJUSnU1?=
 =?utf-8?B?NEpUdi9HWkpjaURhVHhDbTZwbU55QkUyalMwYXU3M0ZDQVZjVXFkekxKeGE2?=
 =?utf-8?B?aVRBSGdOTUVGVEo2K0s2dCsrTElrTG9DaFRSRm5ia2IzV1V3SEVQd0hsUndR?=
 =?utf-8?Q?cZ+jHGwhCakYZTxE=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e066e77-f2c0-45b0-9c84-08df512b51c9
X-MS-Exchange-CrossTenant-AuthSource: GV2PR07MB994642.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:51:00.8447 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yy0ho4bfDDhUGfuf9lx2KZohcCuzrmxXVctIhhyvNtlxlrDZX8gAoqddQPOS++6selYMoI9bzGv7mpNG5nN5FI+YL5VO6SQ4u4+Gu9xL3wY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR07MB10289
X-Mailman-Approved-At: Thu, 03 Dec 2026 13:20:05 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

is there existing or someone working on EFI support for ubifs?

We are using EFI_SIMPLE_FILE_SYSTEM_PROTOCOL which is currently mapped
to ext4 on U-Boot startup. In future we might need to boot from ubifs.

TIA,
Michael

