Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5836606A336
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 01:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u6xN5s/k;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OL7/jtk/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C42D60808;
	Tue,  8 Dec 2026 01:37:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LGEss93mnDEu; Tue,  8 Dec 2026 01:37:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 84E3960727
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796693853;
	b=Jd2aYKFWTmylJN3zo0D+bRoKbNECMGyrvOzq1TAEqJ71FenV0QSVC8oJgojhBxIjbfk1
	 GuJJGIfH95Hw1TCzg5aX1DIQKKYg7sNP7pRZisodSoimmh8cGCA91pP7cy5WFUlP5ky0F
	 lla89j0rNC3CJiR88me+VAFq3cZxhZmAdP+jTnPmQ8KFDB14TuOGOtW8bYwaIkGMFcMJJ
	 qkyQOuTtOjwdA2jsv+PEaKcHeTU5l9Z+hcPIaxgHTxhykuNoTdo3AeHDkdGqFRHrdVkiz
	 LnDx2KXpVITZjCBMAcPrq3RP+BKeSqU3J5EqUEDvIGZu5T/M3/UAG/E50jd6ZyqzMnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oVpK8J/1PYjxN7FySE1+od3YRNTgVisW9f9Z6vdHPO4=;
	b=jUKeCvk+VuQdb5tUcky+C67ns6oYRQwfqes3QbRs0HbU8Nn1gyMvs+Rzi+e4g6UgV3Ka
	 /1JyG27YjlGJfTcZf3AP0mUl+ZJ9D6XRDMgDa5N2fAUcCv1DKkEteLLY2cQlTLLr3lQM9
	 1Uj41OLfDuVuCJXCa1BESzb1fTMsc2H3+Fvxb6rG5pUg/HC52cZWDl+H1CmRfT+/h5AA+
	 YkPU2AuU9yyuzmvGHMV3+9TsfHRbdkE+4CrV+Axi7KvCm1+5ySIxNNpvk5t5f4Tt8BeW7
	 nnJRmYXiGhVBfLsXPcjx7wNFP1vg27M17qrLGw8+BbxWQEl8JBJYXMJXZDHqXI+0Xsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="OL7/jtk/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796693853;
	bh=oVpK8J/1PYjxN7FySE1+od3YRNTgVisW9f9Z6vdHPO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u6xN5s/kADXOTxGmmCh0R2M5JCJ0EWjP/6XdFPWuzhc41irXwKi+pHY9CYqvpi+fc
	 OgFRfscnNZAre43d5FcDJYIRzTAsjsXf9jc2JreBDFFepUsk5X+T2JUZ2J6tnN3sRw
	 +pkMnjzwb5Dc8rpkStZqZW5IYRL6ghQKx48YaB5lA4lbIC+LVrNsOILm0UIlsV0oX0
	 2lD9H/lEtVE3VbtZRNagvxJD7rZTzzFAmxZKVd5v+8/wIbK+IuKAR1CxYfds2jZZsi
	 7rtS8ODZQJnly3on457Fc98J+TY+b4RSRbLRsaTW34NlU+nx0oTFD2didfnMFiiHNA
	 f3SzMXaoguSmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 84E3960727;
	Tue,  8 Dec 2026 01:37:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 491EE1C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:37:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2EB5960727
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:37:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BuwlPdjpy94u for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 01:37:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B3D486071B
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=OL7/jtk/
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B3D486071B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oVpK8J/1PYjxN7FySE1+od3YRNTgVisW9f9Z6vdHPO4=;
 b=OL7/jtk/JySstyDZZ4JM7DqE6F+AVQtjX1rL47YUHt8l/DTvx5whODO30GMRqff0yqUjie1gVR+0uzeokM1mtIWEvHWGN5kFb9rHIgoKFSt7oQn8FJSDh9vpNjd5rie4z4jn0V+bz5O1eVQhJ2u3WlAdVqejyspfETZCg/BzlA3ZWXsl2xoeQcpST2P23RovpzCzNfzBkpVLbTzaTnvQu0GIhiq5b9g1MgBvQ9islyBnO39dRvCJzGckYbkphAyUa0bW0kzyRM52MGVocGT9EWDmtKsz8CKilRbuiz1e9ONiem/3lfTOf6nusEHUw/+XIZY+Doc5wUfisXiVnYJb7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB5130.eurprd04.prod.outlook.com (2603:10a6:10:14::32)
 by PAXPR04MB8896.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 01:37:24 +0000
Received: from DB7PR04MB5130.eurprd04.prod.outlook.com
 ([fe80::299:61d2:8995:f85b]) by DB7PR04MB5130.eurprd04.prod.outlook.com
 ([fe80::299:61d2:8995:f85b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:37:24 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH v2 2/4] thermal: add SCMI sensor thermal zone support
Date: Tue,  8 Dec 2026 09:42:26 +0800
Message-Id: <20261208014228.2025706-2-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208014228.2025706-1-ye.li@oss.nxp.com>
References: <20261208014228.2025706-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0018.APCP153.PROD.OUTLOOK.COM (2603:1096:4:140::9)
 To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB5130:EE_|PAXPR04MB8896:EE_
X-MS-PublicTrafficType: Email
client-request-id: af9cfbac-5bc0-4013-8cc0-b9e12b186dd0
request-id: 3859e7dd-a5ef-4242-daa1-08df54cbce99
X-MS-Office365-Filtering-Correlation-Id: 3859e7dd-a5ef-4242-daa1-08df54cbce99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|19092799006|1800799024|376014|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261022075727099003|261022105027099003|261026140227099003|261022115727099003|261028144727099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: kgQ9y/GVyCayt+VLL14LZNrS/jFNuAFd14/lasNE82TnhxFHXvWF44Ihe7ZIn6Z78sDK1JsrjmheH0AikrcbJafrTQtazQSrQf9vIHwVCOVYZqcs69Nw6lbUaXs3OlUGlSOx95yeK9cVK9quHuvNKAyhZzjp6nrdl7F8Sj24IDE9LIlfsRIT3BISWN2KBqRtXI/x3jbdsYHmnmawCLLgGH8UlmSH7UbOn6AncRfu0glan6FwEdTukU+pn1/deN5GaNa9CeFssQ8hHgWYiaLJmYjm/3BDC4A3lco0DhnhAuco/AETQiZjvAvmpa2ojRuVX7XEwyW8ykU3lTVNGhW0aesV5R4+Wkddf3LroAeQwe2ZjB7mHys/i7R8bQh4iBovlA0bYVBpsB8eex2nu57VRk+QdTuQ9l+fHDFqjUOwzS9+3WGn1BnyTYSiyKg0Q5a9pXuBIVh6TCM+op9tp4VFQ3RLHsPO+eVrloOe6Rz4/WULrsSuqpxMXSFZIroWZ4ruZEF1GP5svuzEIPoZzsgiqPlShbtbyhfglMSFAtMlorNLjuSG2x3JzEA/9qZ7IN/LcsjiYDWqMDi3pcHKZ7lr29tOKex6FpuFHIsUXSwSsI9rgHoAhyD6uN6VEOTPeV0d+6yj/j6l7oXaqlKnatrHnNsEFKttoY1D8/0914+IeF0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(19092799006)(1800799024)(376014)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261022115727099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bkNsQDo1rKbuREWHTHOrHhDVmiYdXkryMz40Nut5X79gd0lWXTDPp+aIO4eN?=
 =?us-ascii?Q?p0d7Yml7ShxKkd2bmnGmW7IRZWj1KR5aNq5zLUlu87tuIR4gMczDCx/HWzWf?=
 =?us-ascii?Q?lr+PY5GCZZG/Cjulli+v5GsiVYQRj/uGQ9fg7+pMKSpOfXBa6SRyQD+6MtnT?=
 =?us-ascii?Q?JBpznug5l8q2y1ld88Qr+Aalpe7PinP6YNxwFqgLp+R50ObKDkFP85dekPKV?=
 =?us-ascii?Q?GqIlY4/yDDIdaF46+ou1Km0x4HmV5dQ6HElRaUIEFHSHQvwPjkOVIdPROQTo?=
 =?us-ascii?Q?/Yu8hF+JBtUQolmrsSC2F2n5/4aKjIy6cQHV0j5dbOsghtFuZuh9HrNeqS8n?=
 =?us-ascii?Q?FDKFGUr/BP6QG37WU22VOV9H94ItOpPpY7ynyrMJQnF4XisGEhIj/EInSOY+?=
 =?us-ascii?Q?0NGtxQVkd3OLzvoBMwmIBdt/hhBTrc7Zif1skT0LcDth3DWEu9QJZsg+N0ft?=
 =?us-ascii?Q?7zkywKcT5Bks6MOy1rl+ZKIPCxDhrG5AvrWCc3k/MaynQC7Stk5I2JuIeXKC?=
 =?us-ascii?Q?wMefyCegedAmwOpuFKEBR/r/vZyrRy9qBeI55hv4nAZftgxWgCDoYK1yPBr7?=
 =?us-ascii?Q?mMoFvpQispi0K8xqb2yFtlLwLnqy8sbAZwj/5T5ADIGvJ+kpZ3msqd6+PKQO?=
 =?us-ascii?Q?UJ+/9JOzz+RiGssnGqotEoCEFc+x/ZgPUKGG1hnXVG2TOuUT0k5E1XI8+FqQ?=
 =?us-ascii?Q?DKt6BmH63I3aIGchWQBcWq8xiItf/HYVzz5xd3ZC4ufaEL7HxKgu7eEKqs6q?=
 =?us-ascii?Q?qzwZs7ApoF8TCIUUzW0PRVfDHkuJ0Sm/iv6JqMpIASghfruZKVEGuQaYLvCj?=
 =?us-ascii?Q?nIc1c4F/w67qbji+pciFFpXzBVOiGkg2vkcCj/52EAx+TblEuCK1PpROiemC?=
 =?us-ascii?Q?eqQ4uYmD/T4lfHF62pBYcirhKGNh6gM3ldCrwAL/SU4JYdIhq5iTTAPnEe1m?=
 =?us-ascii?Q?rVGWDyqBB2GUcMGUj8FX5JHSn63kqDnnxAPsCYyFAZUFTCVLSzXCs9woCpjg?=
 =?us-ascii?Q?hntYYGHfIlyYm7t8ymiVvRFnLfIGwfShy46emDWQMzrPD3MM0c1GEMLv9qA/?=
 =?us-ascii?Q?Q73WVV7zbBUyEpMgrf6ptC2huvaiPqoW2muQppB90UMpJB/XkkRmFAqbxKDd?=
 =?us-ascii?Q?7tK3zqSu1OgKujFVk0YPZAm2QZvXdP9vHNZSfx7lt8nw7aUtvyeP4Zgjju70?=
 =?us-ascii?Q?A3wXpCulYOzHXXaGVXCVT2Koaz9XjnFDDZcwfMUEezfdVf64UCkkGOMuuvi9?=
 =?us-ascii?Q?B7zgTA1yONLpjw7dRwrGHdYhcys+KTVafFYTSFgqd13LA1+i3EaW5YNnpbz0?=
 =?us-ascii?Q?OMX0qwSGa5QK+yicXPccNYYUqL+dn2Bs8gV1++6cOaouqHSPLsYuD0UY7MKk?=
 =?us-ascii?Q?nd8ooW3BOIVI9bto+h7E2ObB98AIfFwxihZjXQAKqR3Pv3pOzEkNSyblbjF2?=
 =?us-ascii?Q?WXAh5gc6IMDhJyDm0d+q1QLUk+y3ys3ouLJqJjdISVJfrlLkT1xyTF943P2s?=
 =?us-ascii?Q?rFlpMU0mp/3UMDqajl26vaj+uNabAg5kImtoBukOMK03zP1TK6b3ohH/IQ5F?=
 =?us-ascii?Q?VeW6ddZjwfxzw5aU0aCfBcFO6XEEfnQOnvx2fpcWqAqf1KLFqKlez2mw/CPV?=
 =?us-ascii?Q?VCpdNaZH0g/D10gYWiYp8RTIZnpMum29wVX392v/AkERT6ztRkFkbKjrZR/p?=
 =?us-ascii?Q?YjzSKF0uZPPlxC1yjYemJQ1OScXV14lCL4egEw6PS6AQYlZSS3EhvZz7828N?=
 =?us-ascii?Q?nEi4uetzuGHFzwRMkaCjl/nH2Uehbpg=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3859e7dd-a5ef-4242-daa1-08df54cbce99
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:37:23.8164 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZCBCNZMpdCPreSUscVgB6QedYlCrS1CZiBHH74JZaXt0Qo5Yplk/TZuDIfE0yq3wCqhC98ZDSrm2zwmnoZG63GyE2vABp0oLo8B2keN/TJg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8896
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

Add a thermal driver for DT thermal zones backed by SCMI sensors.
Use thermal-sensors references to select each zone's sensor ID,
and require a scalar Celsius sensor.

Enable the selected sensor and convert readings to millidegrees
Celsius with overflow checking. Support pre-relocation binding
without issuing SCMI commands during device binding.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
Changes in v2:
 - Remove Assisted-by 

 drivers/firmware/scmi/sensor.c |  11 ++
 drivers/thermal/Kconfig        |  12 +++
 drivers/thermal/Makefile       |   1 +
 drivers/thermal/scmi_thermal.c | 185 +++++++++++++++++++++++++++++++++
 4 files changed, 209 insertions(+)
 create mode 100644 drivers/thermal/scmi_thermal.c

diff --git a/drivers/firmware/scmi/sensor.c b/drivers/firmware/scmi/sensor.c
index 4d22287d15e..03fe3189742 100644
--- a/drivers/firmware/scmi/sensor.c
+++ b/drivers/firmware/scmi/sensor.c
@@ -8,6 +8,7 @@
 #include <scmi_agent-uclass.h>
 #include <scmi_sensor.h>
 #include <asm/unaligned.h>
+#include <dm/lists.h>
 #include <linux/errno.h>
 
 /*
@@ -296,6 +297,15 @@ int scmi_sensor_enable(struct udevice *dev, u32 id)
 	return scmi_sensor_config_set(dev, id, config);
 }
 
+static int scmi_sensor_bind(struct udevice *dev)
+{
+	if (IS_ENABLED(CONFIG_SCMI_THERMAL))
+		device_bind_driver(dev, "scmi_thermal_zones",
+				   "scmi_thermal_zones", NULL);
+
+	return 0;
+}
+
 static int scmi_sensor_probe(struct udevice *dev)
 {
 	struct scmi_sensor_priv *priv = dev_get_priv(dev);
@@ -322,6 +332,7 @@ static int scmi_sensor_probe(struct udevice *dev)
 U_BOOT_DRIVER(scmi_sensor) = {
 	.name = "scmi_sensor",
 	.id = UCLASS_NOP,
+	.bind = scmi_sensor_bind,
 	.probe = scmi_sensor_probe,
 	.flags = DM_FLAG_PRE_RELOC,
 	.priv_auto = sizeof(struct scmi_sensor_priv),
diff --git a/drivers/thermal/Kconfig b/drivers/thermal/Kconfig
index 3b7e807a024..54301eea6d0 100644
--- a/drivers/thermal/Kconfig
+++ b/drivers/thermal/Kconfig
@@ -8,6 +8,18 @@ config DM_THERMAL
 
 if DM_THERMAL
 
+config SCMI_THERMAL
+	bool "Thermal adapter for SCMI sensors"
+	depends on SCMI_FIRMWARE
+	select SCMI_SENSOR
+	help
+	  Bind enabled /thermal-zones nodes directly under their SCMI sensor
+	  protocol device. The provider needs #thermal-sensor-cells = <1>, and
+	  each zone must reference one SCMI sensor ID in thermal-sensors.
+	  At probe time, discover that ID, require a scalar Celsius sensor and
+	  enable it. Readings are in millidegrees Celsius. Missing zones create
+	  no thermal devices; other sensor types remain usable through SCMI.
+
 config IMX_THERMAL
 	bool "Temperature sensor driver for Freescale i.MX SoCs"
 	depends on MX6 || MX7
diff --git a/drivers/thermal/Makefile b/drivers/thermal/Makefile
index 475026a5ab2..530e7d1a1cb 100644
--- a/drivers/thermal/Makefile
+++ b/drivers/thermal/Makefile
@@ -4,6 +4,7 @@
 # Author: Nitin Garg <nitin.garg@freescale.com>
 
 obj-$(CONFIG_DM_THERMAL) += thermal-uclass.o
+obj-$(CONFIG_SCMI_THERMAL) += scmi_thermal.o
 obj-$(CONFIG_IMX_SCU_THERMAL) += imx_scu_thermal.o
 obj-$(CONFIG_IMX_THERMAL) += imx_thermal.o
 obj-$(CONFIG_IMX_TMU) += imx_tmu.o
diff --git a/drivers/thermal/scmi_thermal.c b/drivers/thermal/scmi_thermal.c
new file mode 100644
index 00000000000..b5b6b810098
--- /dev/null
+++ b/drivers/thermal/scmi_thermal.c
@@ -0,0 +1,185 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2026 NXP
+ */
+
+#include <dm.h>
+#include <limits.h>
+#include <dm/device-internal.h>
+#include <dm/device_compat.h>
+#include <dm/read.h>
+#include <thermal.h>
+#include <scmi_sensor.h>
+#include <linux/errno.h>
+#include <linux/math64.h>
+
+struct scmi_thermal_plat {
+	u32 id;
+};
+
+struct scmi_thermal_priv {
+	struct scmi_sensor_info sensor;
+	bool found;
+};
+
+static int scmi_thermal_sensor_id(ofnode zone, ofnode provider, u32 *id)
+{
+	struct ofnode_phandle_args args;
+	int len, ret;
+
+	/* Exactly one phandle and one ID; reject partial trailing cells too. */
+	if (!ofnode_get_property(zone, "thermal-sensors", &len))
+		return -ENOENT;
+	if (len != 2 * sizeof(u32))
+		return -EINVAL;
+
+	ret = ofnode_parse_phandle_with_args(zone, "thermal-sensors",
+					     "#thermal-sensor-cells", 0, 0, &args);
+	if (ret)
+		return ret;
+	if (!ofnode_equal(args.node, provider) || args.args_count != 1)
+		return -EINVAL;
+	*id = args.args[0];
+
+	return 0;
+}
+
+static int scmi_thermal_of_to_plat(struct udevice *dev)
+{
+	struct scmi_thermal_plat *plat = dev_get_plat(dev);
+
+	return scmi_thermal_sensor_id(dev_ofnode(dev), dev_ofnode(dev->parent),
+				      &plat->id);
+}
+
+/* Convert using unsigned magnitude, including S64_MIN. This avoids signed
+ * overflow and gives truncation toward zero for negative division.
+ */
+static int scmi_thermal_convert(s64 value, int exponent, int *temp)
+{
+	bool negative = value < 0;
+	u64 magnitude = negative ? 0ULL - (u64)value : (u64)value;
+	u64 limit = negative ? (u64)INT_MAX + 1 : INT_MAX;
+	u64 divisor = 1;
+	int scale;
+
+	if (!temp || exponent < -16 || exponent > 15)
+		return -EINVAL;
+	scale = exponent + 3;
+	if (scale >= 0) {
+		while (scale--) {
+			if (magnitude > div64_u64(limit, 10))
+				return -ERANGE;
+			magnitude *= 10;
+		}
+	} else {
+		while (scale++)
+			divisor *= 10;
+		magnitude = div64_u64(magnitude, divisor);
+	}
+	if (magnitude > limit)
+		return -ERANGE;
+	if (negative && magnitude == (u64)INT_MAX + 1)
+		*temp = INT_MIN;
+	else
+		*temp = negative ? -(int)magnitude : (int)magnitude;
+
+	return 0;
+}
+
+static int scmi_thermal_get_temp(struct udevice *dev, int *temp)
+{
+	struct scmi_thermal_priv *priv = dev_get_priv(dev);
+	s64 value;
+	int ret;
+
+	if (!temp)
+		return -EINVAL;
+	ret = scmi_sensor_read(dev->parent, &priv->sensor, &value);
+	if (ret)
+		return ret;
+
+	return scmi_thermal_convert(value, priv->sensor.exponent, temp);
+}
+
+static int scmi_thermal_find(const struct scmi_sensor_info *info, void *ctx)
+{
+	struct scmi_thermal_priv *priv = ctx;
+
+	if (info->id != priv->sensor.id)
+		return 0;
+	if (info->has_axes || info->type != SCMI_SENSOR_TYPE_CELSIUS)
+		return -ENODEV;
+	priv->sensor = *info;
+	priv->found = true;
+
+	return 1;
+}
+
+static int scmi_thermal_probe(struct udevice *dev)
+{
+	struct scmi_thermal_plat *plat = dev_get_plat(dev);
+	struct scmi_thermal_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	priv->sensor.id = plat->id;
+	priv->found = false;
+	ret = scmi_sensor_discover(dev->parent, scmi_thermal_find, priv);
+	if (ret)
+		return ret;
+	if (!priv->found)
+		return -ENODEV;
+
+	return scmi_sensor_enable(dev->parent, priv->sensor.id);
+}
+
+static const struct dm_thermal_ops scmi_thermal_ops = {
+	.get_temp = scmi_thermal_get_temp,
+};
+
+U_BOOT_DRIVER(scmi_thermal) = {
+	.name = "scmi_thermal",
+	.id = UCLASS_THERMAL,
+	.ops = &scmi_thermal_ops,
+	.probe = scmi_thermal_probe,
+	.of_to_plat = scmi_thermal_of_to_plat,
+	.flags = DM_FLAG_PRE_RELOC,
+	.plat_auto = sizeof(struct scmi_thermal_plat),
+	.priv_auto = sizeof(struct scmi_thermal_priv),
+};
+
+static int scmi_thermal_zones_bind(struct udevice *dev)
+{
+	ofnode provider = dev_ofnode(dev->parent);
+	ofnode zones = ofnode_path("/thermal-zones");
+	ofnode zone;
+	int ret;
+
+	if (!ofnode_valid(zones) || !ofnode_is_enabled(zones))
+		return 0;
+	ofnode_for_each_subnode(zone, zones) {
+		if (!ofnode_is_enabled(zone))
+			continue;
+		/* Ignore zones belonging to another thermal provider. */
+		if (!ofnode_equal(ofnode_parse_phandle(zone, "thermal-sensors", 0),
+				  provider))
+			continue;
+		ret = device_bind_with_driver_data(dev->parent,
+						   DM_DRIVER_GET(scmi_thermal),
+						   ofnode_get_name(zone), 0, zone,
+						   NULL);
+		/* Keep the protocol and other zones usable if one bind fails. */
+		if (ret)
+			dev_err(dev, "Error binding thermal zone %s: %d\n",
+				ofnode_get_name(zone), ret);
+	}
+
+	return 0;
+}
+
+U_BOOT_DRIVER(scmi_thermal_zones) = {
+	.name = "scmi_thermal_zones",
+	.id = UCLASS_NOP,
+	.bind = scmi_thermal_zones_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
-- 
2.50.1

