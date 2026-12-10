Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3A1606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RfpW3hXf;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=O6JA6JAm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1AE8B82096;
	Thu, 10 Dec 2026 14:24:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1czykCM25nnX; Thu, 10 Dec 2026 14:24:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 23EAD8207B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912644;
	b=GL2FhPWO3x59zLZEZ6U4kKyHIkfTxbSyX4ihNJumqJm/eE4c+Ftj6X39BunIeGXQfwlU
	 fWlg2SqX5yvNiGxAaHNmqzvuGlM/FdRFn0yMgrPeeY1s0S9EfoMuBLI4EFdqcljordWXo
	 BP07XHu8Qc5NaDOd2Vt8nAHvyJyF/2SZ7SupMKYtkYVMqd3xeuKo23J19e7FZkdIZ6WqU
	 utFBP4XGYaa2SeysbH+303kVT5hotluLkc50kk43LX1n2pUjwE5q29geUSf/G+ARAG+hy
	 FBEjPS0qFR+qT8VAv5BdyvUiY+x/9SD89qIJ4HoGY+Ms9/vLtnBx0bc44dboXqD/idw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912644;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Oot+KBPMk7KcYRlEfeHwvlxUPVydc0ZP4KI9RwcXrK8=;
	b=Do/cxC7S2bPb49SF5G3pKrTCckg8S1fzSeZwsRlZAQm5zRlEzScbUezvonZMvaTNSdFJ
	 enePk6aiR5QCkBy5IQbUKxgm2abxXwONVyp7Vxyk0d/uOAzTFUFQImi+ZgTr1ClGDZ6Pe
	 6B57nJfvFJXYsMrGyLHBZ762wm5zUC4ndIZcq/vUQyDJ1+w0+H/hffLAeWtt/RulB/31a
	 z4/dM5DkWLg1CyLUFSM+M/Ka1NtZA5fF0rosiJ+BQQu/CcfrKMketRK8n93libMVihWs0
	 6S3g5HIRLWvD2kHbgU9/+9jmSL3vVWwhwq5CDdOfdBNezUIwopHtJVRibgvrqVc26Hg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912644;
	bh=Oot+KBPMk7KcYRlEfeHwvlxUPVydc0ZP4KI9RwcXrK8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RfpW3hXfh79ixp3nt09+oLxJenIapag1EOMiwOz4tv0sZuPdeHBizzC++bMlzmxBc
	 rfHV00k6eqrv4vVyo+pdJi0YU9DZRySIbzaW47JUCdJ+s+dLzl9QO9QV34kUwBF+4I
	 KlhOkldVeZHWTqX8as9yIe2e+Ch3AkKOlEul2F+HnVXdmM1FsrP6FpNUiQHkZ9GLp6
	 Ffm/t6BYI/yhetuae2RAtZFYuOAJeoiu5kZiGCpQbJ2DZiQUxhohE4l4aXNOP66b/U
	 OuxB/wkMJLBY5iM8hqEfoHOxRAtOcnchbTAInBmYbdTVHzP7BQZDFmX+U0VjH6p8Mb
	 eOM4OhpfnQkIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 23EAD8207B;
	Thu, 10 Dec 2026 14:24:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FD60426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 05B6A40071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l0CpFZyn6lAK for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:30:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 181B1400BC
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d405::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d405::1;
 helo=tyvp286cu001.outbound.protection.outlook.com;
 envelope-from=zhang_jia_ming@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=O6JA6JAm
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d405::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 181B1400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oot+KBPMk7KcYRlEfeHwvlxUPVydc0ZP4KI9RwcXrK8=;
 b=O6JA6JAmIA4OKHHeFx46BW9kfDwpfe8YuwOfrfdjEpCdvzX77tywFnCc5LrLrDSbOpr7smX/jZiZ1sW6OH4QFQguXjYir2WnF4ocAJy+zjxoT3+yNere/IhJvoYWPnCCUw+KaejTKREiU+178AkABfzx7knN0Jx3qEDcFQLG/c00FrLeKezMY9JOFtlSK/A1AUdXIlxhdlQCkRmiV1NzaF/hZxMbO53qZtFn/AbTC9JCM6VjY7d7473CWTp1mvFYyS8XeOaTQ+JHgy7QfQHTeWmspMOLNQeAHM+YG13WqUifaXCWVmjQ7MN6C+tB3xlPs3l2JOCdDdjFmGd8b39aaw==
Received: from OS9PR01MB15774.jpnprd01.prod.outlook.com
 (2603:1096:604:3d5::14) by TY4PR01MB332499.jpnprd01.prod.outlook.com
 (2603:1096:403:702::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:30:11 +0000
Received: from OS9PR01MB15774.jpnprd01.prod.outlook.com
 ([fe80::4040:98ed:caae:d514]) by OS9PR01MB15774.jpnprd01.prod.outlook.com
 ([fe80::4040:98ed:caae:d514%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 09:30:11 +0000
From: zjm54321 <zhang_jia_ming@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 zjm54321 <zhang_jia_ming@outlook.com>
Subject: [PATCH v2 4/4] rockchip: rk3308: Retire active BootROM USB IRQ in SPL
Date: Thu, 10 Dec 2026 09:29:54 +0000
Message-ID: <OS9PR01MB15774B2BCECDBE100C01B266CC9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <OS9PR01MB15774348DD5A1374C5BF66B25C9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
 <OS9PR01MB15774348DD5A1374C5BF66B25C9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0050.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:3::6)
 To OS9PR01MB15774.jpnprd01.prod.outlook.com
 (2603:1096:604:3d5::14)
X-Microsoft-Original-Message-ID: <20261210092954.158427-5-zhang_jia_ming@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9PR01MB15774:EE_|TY4PR01MB332499:EE_
X-MS-Office365-Filtering-Correlation-Id: 45c116e4-e08d-4122-0508-08df56a02fe1
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|25010399006|51005399006|8060799015|19110799012|37011999003|260925184616899003|24021099003|12121999013|23021999003|15080799012|5072599009|41001999006|40105399003|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?mEU7pOIkxkCCbQeygvBl/wUgbv81ix1lIQUq05m7Fkvyl72/uhXxZPNY3B2/?=
 =?us-ascii?Q?vWu42pKXpEb8Vjtc1HGZyD9TzLMXlCi7vpGGhKYfEGSLERzveQEbluRPRFIe?=
 =?us-ascii?Q?A6dZR7bKb75B8ODKCGWKqVicCi0CXKcoVJDpddipb1lNs3apucu8HesNMc0S?=
 =?us-ascii?Q?cnWb/J5zfjg6vuuDDY2N2KDEkGYieuRgWVz09dlkcyh9ZW2+xteO3wo7mimZ?=
 =?us-ascii?Q?t8zV2utZU2FBd4/0b8CdYcmDpDd9SlhOyLuCMEPoCwnSyG4ME51rEo898KKS?=
 =?us-ascii?Q?NwzbHXyG2atVEXuO5vcJ0cVn+nhc8y3XvGrmNrzbqzJ8MTlVec1jG9pz9f7f?=
 =?us-ascii?Q?CpjEMmjv/y5wXfm8UJWmpv6APflSDzv2eL6gbzPmvD9b/IyPld/p1+Rc4rgY?=
 =?us-ascii?Q?sIgbXMtgcj5gWiHrB7+GSMmKLCFixkwGojKGIUOzremRMVpRLPpAFbHcpfOM?=
 =?us-ascii?Q?e1b87cZuOvbhZP05lJpR0pUakiH76tGvVrhhhoxI3+11tW6nx6eFV2+olG/k?=
 =?us-ascii?Q?5pOKiga/Xjn9N8ZJhz684dwFhHcyMTLKblWUf0X/xW17AWkYMLrt4rg5xa6g?=
 =?us-ascii?Q?k/Hf7a/zC99e+tNP8emcspByUkOzk9YjqzLglhHLYqQ1W23+RKCmmy2AB+2i?=
 =?us-ascii?Q?omsdbh6AaAkagcyYsFXmMWWO7Be4sntugBmvWLj++JcRBC4ArOPMWtBMEDvv?=
 =?us-ascii?Q?TyvvmOjpiCJ6o9OBGfvZfAT+klAfrXpxEnpPUJYweFnt2DdXRIFSzY60FCv6?=
 =?us-ascii?Q?TNXUbelMvXH0XM55rCHHPlAXfp7fzncOU2aYbvS8DRGLT5tlrDG+iHOKmnHT?=
 =?us-ascii?Q?NbW1xayCEW87pdCyHcz3xzYGeu8RTyzVLw4p4wg+oqvaTw+Q48HHSYQwtY0k?=
 =?us-ascii?Q?9Pbp0pxLCnsP65INhptjvjOW9Om0/P1zEYdIRLY/TIcElbv1tD/CCo7mTQMz?=
 =?us-ascii?Q?JAjPy08yMiS7+oKf2GhwM4NUIRZjCG8DqSirJGvpOIDujshQrLOXtku7VrlX?=
 =?us-ascii?Q?AH0EbZKnZyUusvF51N15+8aqcDQaY0x3azwW3WM+FEUInpevncWGABCBeXfL?=
 =?us-ascii?Q?JMQpCjzX?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GbE/LWWvbJnMTJUam2RaKWilLw42M6NfN3NjxxRYoVKBkgE7HV8Wp3ytImC/?=
 =?us-ascii?Q?Q3qObleVVQzJb2bB5V8OrJJLCoIaedP3PqCEr1L+N+i9Wk0v5z0QYR5xoxBJ?=
 =?us-ascii?Q?a0eMU7vulzAOLooovl0DQ/rg8Vv7R+JL7REdi0PWdGAQkdy9GptEH8m5p72n?=
 =?us-ascii?Q?DvwED/qtWeRi7masGcgh4v/RlDtWbWp6G4oFVKnIkqYrCAz0PuIyJN9Sxaqp?=
 =?us-ascii?Q?5Batig9hZ0CrpusXt72QzAFL10NR+66OnKMDqQwcXvgd2IvGlug+5ppSYPfe?=
 =?us-ascii?Q?IzNMfVsw5mQb52frsf9HEz+BeCghmxooAWybLCYyyINVDBhZ5gidhqVNfc4V?=
 =?us-ascii?Q?Zv6cF3cG4JSrBPTYGyqg1cctbGarBs8QiDWJEuqFoQ7BtwSW7isFiHuN4gu9?=
 =?us-ascii?Q?vK00od3Od8yRReuP8QHkDcedYwgkl3kk0+ixNSINsL5LRjFGOhZYIaYuXOnZ?=
 =?us-ascii?Q?f3DTZ+u8eX8qfLWAxMMAK0pgP7luHEPXpqL7sRDpTQ5Fg/dcvn3L+rncf4SX?=
 =?us-ascii?Q?J4+kdEsOHYxo4skIXzB+Q3o9z3UqDvMWggv+tUt8GV5EJqWEi1FIw1E/X0NI?=
 =?us-ascii?Q?j4v5KwV5o/bBXgv8OTpC2s98CMPeYGAFHzY2iG2F1nEhbph8bqB47sssCM9p?=
 =?us-ascii?Q?uRNswY5gOv1bNbZEo6Qf1N0FueuTkH6t6L3NETLjO2HCgeQy/6Px/W0lYa1m?=
 =?us-ascii?Q?iiA4rN6F9nsVuh1g5hUNHvNPo/MkqlBKElEJ6z92qcNo1gXcxSGkSsjK+dTu?=
 =?us-ascii?Q?Nf0dZHTPVCnhQNQ25gLPNJGSg4lOt1v9Eqcjgkc8gHmcl4in/QWYCIQl3/fb?=
 =?us-ascii?Q?QKDwj8kT54YOQXU/7g3e34iq7sGgSA13t0U+tearhs7zBtYG8esJBQVEH+vn?=
 =?us-ascii?Q?kMi0l59yD7vvrY82n8sKjHs51h6LTl3hDBaFd2Uc4biL0/2gFXLTn//lSA4w?=
 =?us-ascii?Q?fu2jgw/jJpeS0A8P2qDLULhdZP94XM0gFMyIzit0kdllPeq0geWfQpvh3oe9?=
 =?us-ascii?Q?uaKh1laU3tNgMlzmpj8/uFR+8Z46N24MXOBWB8VGFndOQQoq0uOvqDiNXoQ9?=
 =?us-ascii?Q?43uLGsGGbWz30xlCyNJVsraB/19RAA7+7U4E+DJ61dz9eUEPSeUk+of2WKeT?=
 =?us-ascii?Q?vIayo/okYZK6HBS8fKcN7hBcHHE4UgZFIQ3rBkiSHqF9KHYsOMkt4isYTXxc?=
 =?us-ascii?Q?FP5t5bhyaLfH6TN1Bn6VHZGQmaHa6jzuvMHW2py2+X6D38/sg0QNQmWip2BO?=
 =?us-ascii?Q?A3lu0On6TpHN8jjvNJorxe9L7O7Wz1G0XYv6yAg8roZMmS59MzhUT8iDJCDw?=
 =?us-ascii?Q?ekOHQPBPII4Z8YLX2koMTiAGqOl/58p4yIzNl8iwV0Bafuu/oZbughS86Efe?=
 =?us-ascii?Q?gKtpLgsQ/mwZ1KWRFQ1kePdvWiLl4Ok4rkaE5kOeNZ9QKqgnVJDdP6uvw8Hq?=
 =?us-ascii?Q?LyO/aUrpOixc06KVfjQqtke1cBkwyNPE1U6cKtawcI1/j7fuxUDclg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45c116e4-e08d-4122-0508-08df56a02fe1
X-MS-Exchange-CrossTenant-AuthSource: OS9PR01MB15774.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:30:11.0743 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB332499
X-Mailman-Approved-At: Thu, 10 Dec 2026 14:23:54 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When SPL is loaded over USB Maskrom (0x0472), the RK3308 BootROM jumps
to the downloaded payload from inside its DWC2 USB OTG interrupt handler
(GIC_SPI 66, INTID 98 / 0x62) without writing GICC_EOIR.

As a result, INTID 98 remains active in GICD_ISACTIVER3 and CPU0 keeps
an elevated active priority in the GIC-400 CPU interface. Rockchip's
proprietary Boot1 explicitly writes 0x62 to GICC_EOIR and disables
GICD_ICENABLER0..3 before handing off to BL31, whereas mainline U-Boot
SPL does not. Because BL31 does not clear active SPIs or active
priorities, Linux subsequently hangs during secondary CPU bring-up
(IPI), TSADC, and FIQ debugger initialization.

Retire INTID 98 and clear GIC-400 distributor and CPU interface active
state at the start of arch_cpu_init() in SPL. Cold boots from eMMC/SD/SPI
leave INTID 98 inactive and return immediately without touching the GIC.
Define GICD_BASE and GICC_BASE in include/configs/rk3308_common.h, as on
other Rockchip platforms.

Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
---
Changes in v2:
- Move GICD_BASE and GICC_BASE to include/configs/rk3308_common.h.
- Call a static helper at the start of arch_cpu_init() in SPL instead of
  adding a shared SPL hook.
- Remove the redundant CONFIG_SPL_BUILD check.
- Update the commit message to match, following Massimo Pegorer's review.

 arch/arm/mach-rockchip/rk3308/rk3308.c | 37 ++++++++++++++++++++++++++
 include/configs/rk3308_common.h        |  3 +++
 2 files changed, 40 insertions(+)

diff --git a/arch/arm/mach-rockchip/rk3308/rk3308.c b/arch/arm/mach-rockchip/rk3308/rk3308.c
index 4e0f7470..0322449d 100644
--- a/arch/arm/mach-rockchip/rk3308/rk3308.c
+++ b/arch/arm/mach-rockchip/rk3308/rk3308.c
@@ -2,12 +2,14 @@
 /*
  *Copyright (c) 2018 Rockchip Electronics Co., Ltd
  */
+#include <config.h>
 #include <init.h>
 #include <asm/armv8/mmu.h>
 #include <asm/arch-rockchip/bootrom.h>
 #include <asm/arch-rockchip/cru_rk3308.h>
 #include <asm/arch-rockchip/grf_rk3308.h>
 #include <asm/arch-rockchip/hardware.h>
+#include <asm/gic.h>
 #include <asm/io.h>
 #include <linux/bitops.h>
 
@@ -36,6 +38,8 @@ struct mm_region *mem_map = rk3308_mem_map;
 #define GRF_BASE	0xff000000
 #define SGRF_BASE	0xff2b0000
 #define CRU_BASE	0xff500000
+#define GICC_CTLR_EOIMODES	BIT(9)
+#define RK3308_USB_OTG_INTID	98	/* GIC_SPI 66 + 32 */
 
 enum {
 	GPIO4D3_SHIFT           = 6,
@@ -122,12 +126,45 @@ __weak void board_debug_uart_init(void)
 #endif
 
 #if defined(CONFIG_XPL_BUILD)
+static void rk3308_retire_bootrom_usb_irq(void)
+{
+	void __iomem *gicd = (void *)GICD_BASE;
+	void __iomem *gicc = (void *)GICC_BASE;
+	u32 reg = GICD_ISACTIVERn + (RK3308_USB_OTG_INTID / 32) * 4;
+	u32 bit = BIT(RK3308_USB_OTG_INTID % 32);
+	u32 lines, i;
+
+	/*
+	 * On USB Maskrom (0x0472) boot, the RK3308 BootROM jumps to SPL from
+	 * inside its DWC2 USB IRQ handler (INTID 98) without issuing GICC_EOIR.
+	 * Retire the active IRQ and clear GIC-400 state before entering BL31.
+	 */
+	if (!(readl(gicd + reg) & bit))
+		return;
+
+	writel(RK3308_USB_OTG_INTID, gicc + GICC_EOIR);
+	if (readl(gicc + GICC_CTLR) & GICC_CTLR_EOIMODES)
+		writel(RK3308_USB_OTG_INTID, gicc + GICC_DIR);
+
+	lines = (readl(gicd + GICD_TYPER) & 0x1f) + 1;
+	for (i = 0; i < lines; i++) {
+		writel(0xffffffff, gicd + GICD_ICENABLERn + i * 4);
+		writel(0xffffffff, gicd + GICD_ICPENDRn + i * 4);
+		writel(0xffffffff, gicd + GICD_ICACTIVERn + i * 4);
+	}
+
+	writel(0, gicc + GICC_APRn);
+	writel(0, gicc + GICC_NSAPRn);
+}
+
 int arch_cpu_init(void)
 {
 	static struct rk3308_sgrf * const sgrf = (void *)SGRF_BASE;
 	static struct rk3308_grf * const grf = (void *)GRF_BASE;
 	static struct rk3308_cru * const cru = (void *)CRU_BASE;
 
+	rk3308_retire_bootrom_usb_irq();
+
 	/* Set CRYPTO SDMMC EMMC NAND SFC USB master bus to be secure access */
 	rk_clrreg(&sgrf->con_secure0, 0x2b83);
 
diff --git a/include/configs/rk3308_common.h b/include/configs/rk3308_common.h
index 2de55538..50cb79b1 100644
--- a/include/configs/rk3308_common.h
+++ b/include/configs/rk3308_common.h
@@ -10,6 +10,9 @@
 
 #define CFG_IRAM_BASE			0xfff80000
 
+#define GICD_BASE			0xff581000
+#define GICC_BASE			0xff582000
+
 #define CFG_SYS_SDRAM_BASE		0
 #define SDRAM_MAX_SIZE			0xff000000
 
-- 
2.56.1
