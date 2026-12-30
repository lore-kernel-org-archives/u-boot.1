Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BBD606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tk+AYItA;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=i3pMCp4W
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7837A80B79;
	Wed, 30 Dec 2026 13:48:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yWGF9tuyrKrR; Wed, 30 Dec 2026 13:48:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 29FCD80B9D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798638522;
	b=KUs3BgZLmB/wOcPE6lgKWFPZZNR7dUMliagPqe6Gq7WIzl3Y0juROYMvf2dkZ7fshiWO
	 iaGIj4mSqt2wh+Rk9GriYdlqJ1+mBs/yjUQWLUmDil4eOQqRgd+t6NEqaxauKZei/7QFO
	 ZBxS6UMsUYK8XcfFrxkTaSmfTgVnjowbbTbBCaZQFRHEmVvmH4Cn+agq/Ys1mriuiGiJi
	 t3WwcmPZ3QIwRHQyujZcqn2eRjntRaDHjzW9D1S776kIX+zDD5ordtNK3/vAuSAkY2Yhf
	 ZSaPSEALcH1j4TnWitSvdo93wbOyhqz/H+e9+432CmCEcYkbcgLXJbp1NngzXqodWjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798638522;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=IMqYApI15/dGIrSenP+q+o41tdYitW/UXzK29YLWF2M=;
	b=BNcgAJANiHzvpwPqOXPsJdyI1aNiMCT58+dk7BH/ThawgWJl+Uu87zvPHf8rGLWekPV1
	 i8h1XTxGjDNvmmQj32yi6zDWrn3+beKmonT3l4q3sJSQYU77uxPjxHOdN5CX542s3Ca0a
	 2QUy7TG4xO7pLss9xtAYpt4yfPZivmSaHb34bNXuNos5dJ7lWMlk/1iuZ2dDXAetO+7Hr
	 QpkDFHuhSMWouW+bbMRtS3sdN5wUABV0xvLK0+rgMPkaL88kWPkDcU/1vNIMMlcLGT9l0
	 4Q1GzT7G03+TduEGQVcIgxwZHEXBV+dcPxpQJEILRzajRLNT4755RhHw1vUUVeyDcJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798638522;
	bh=IMqYApI15/dGIrSenP+q+o41tdYitW/UXzK29YLWF2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tk+AYItA8RCwPRlRPNgny61Vn3aHUsTDlUz7vWJaig72PH4FLdS9kTxkJFeMpAedh
	 9YAPbXImRNqKGvEN6Ym7YjnKt9IiRy79RmvCf4rXk7hjG5M20VnUyKRciLM6XTPSLf
	 cV4Q5DCLRiZA+JKN0m+1qppwLLj7p0977QGaAQlC8lQT5w8HIrfhfQtV2TzYZRPW8N
	 IdTGVv3G7DpUwHPoUlcwoIdNYWmbUps8FXqy+zHi6SW0kQ1M83GLjhkrUK1xXME63Q
	 js21otJBJUilFmCe6d0FQ9zvycpBLCsa3jrydkZ5AwrupUuXekbCVD3XWXRb/dWF4K
	 iLyx4AqoDGZ5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29FCD80B9D;
	Wed, 30 Dec 2026 13:48:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FD0FD7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 11CBB60629
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lBkJfCfp64UG for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 07:28:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D58C0605CE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c10c::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c10c::1;
 helo=sa9pr02cu001.outbound.protection.outlook.com;
 envelope-from=tze.yee.ng@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=i3pMCp4W
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazlp170130001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10c::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D58C0605CE
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IMqYApI15/dGIrSenP+q+o41tdYitW/UXzK29YLWF2M=;
 b=i3pMCp4WNKhkvzq3M0NWR/jBaxXppeasCGbKnR8weAYjMQv5QXYZjbcs1379PT0mMKvwUVRbqCmlPcJeQ3mdZYu8mJzbpRa7e/fWmckBOG1OhBqvnul6NbUmCK9Q/1Aj2l8Wpnhb7HQ/Qzb2fbVPoueqKFXRkctnDniko6BQQWPr0Mh7YtJUD5Gfo8qAICBvFN52nzlvKYt8yWgbTWO9+buQgTrc9n0XKCUpBdDszfgiiGI7zfl+0weU9HPZKNW5cMuG2tGpBHLAjCMVdXdDgOLvKBXO1D4j00Y4gWZrAGxH9j/3jJY+pTAcb3Pse0y2lgVoz0N2vaHQoq9wW9GT2A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by SJ0PR03MB6373.namprd03.prod.outlook.com (2603:10b6:a03:38c::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 07:28:17 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 07:28:17 +0000
From: tze.yee.ng@altera.com
To: u-boot@lists.denx.de
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 u-boot@lists.u-boot-project.org, chen.huei.lok@altera.com,
 alif.zakuan.yuslaimi@altera.com, boon.khai.ng@altera.com,
 kok.kiang.hea@altera.com
Subject: [PATCH v3 0/4] mmc: sdhci-cadence6: harden PHY config tables and
 enable Agilex5 UHS modes
Date: Wed, 30 Dec 2026 15:28:06 +0800
Message-Id: <20261230072810.2360280-1-tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20261111085056.15418-1-tze.yee.ng@altera.com>
References: <20261111085056.15418-1-tze.yee.ng@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0078.namprd03.prod.outlook.com
 (2603:10b6:303:b6::23) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|SJ0PR03MB6373:EE_
X-MS-Office365-Filtering-Correlation-Id: 87b03cc9-d6a3-4dfc-0cdf-08df6646788d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|11063799006|56012099006|6133799003|3023799007|18002099003|22082099003|55112099003|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: mp2EKfnHxTu44qTkS4nUZH6o1SX1BQcYVntlzd768/4ltDw3YXuBQoJy3TUSILRhvw7gpYemOYT26nxOr9UHhkdb53xGylC+xV7kUTveFjZj2D1UGyL2E9nniRpAp2PjjOq1lVHjCKRzZHsv21k8EiSRdxoDLR3ti0sy66G2s0HgsSvyk6JCkrbwRJPqWlNr7iJZodtDH7Z/P4hwT1kvWDgdDxvPJjQnVU+jw5mA5QeJDgroESeb4sWq6iClZ86MQQLghm5okziWPfbfXJKwM+jyi7Pcwu3Bl5DGCrWtdsORdcjSTrtzutZDdNP9ez/y/A0EkhfYNn41KJibEKyGKMGGhOsR7fUY3YUrxdem6aqizFwU6rXtDfAGCIpCh2SZz7E/X0b4oJ2Mo9EiaPyawRL3M2g0ulW5PtjsVL18isZtitiSIY9pfMIMhmHtxec10vandhnYD4ulApMyl7FJtkrKwrqlu/abTofMMgTz4Qz9DUWlwM6FMprRWyR9MDvdQfBZYYy5O1dpR0ei0K1isRMR2K/H6+cze5UZAla1ECL9MrCGITEv4RL2o+nb5B8nZkNeOzI9DLd3Fu3Bri670XTjmcC70SbGlnkSzm5ebRqiyRIoaVvVb3L9ahUK+5p3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR03MB5950.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(55112099003)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bxuq+DuNb8LMckLMwK74janoIBr1xLrTYhN8mj9WOKzErkM/++eQCaCwRBK2?=
 =?us-ascii?Q?BrbCaquzEvo2lpaP5yG9xbL4/IxO1+gFipf7ex6rIfvdWXTcLsao1ogHDdlT?=
 =?us-ascii?Q?upFsbjhtsJmoc4NQ/fkyPuk05WHtmVXwGeUHlq04tzUfnJyAiKwS1u7u2l75?=
 =?us-ascii?Q?WYK8Ni/aAP27kOWiJsI02pooJqu4NGJc92CylFtlsYeYa8DeVX/vs1Asewl5?=
 =?us-ascii?Q?nUk0RwKuhQbU1v+yl/28HThRwc3qK6rT47xWbW1EPx+lCgETnHFmMXdRjagn?=
 =?us-ascii?Q?G5P965F302Kw10aJMuIngXl/jptHDXPugPeOSn3QSFOej3T1NZgidUYM6kiV?=
 =?us-ascii?Q?yRSyykwKbKLpRqZBdiUOJUX/ySk36UDbee8RWvHfrBht1ufGuyOTR0S6n1pO?=
 =?us-ascii?Q?AuIh9cnR9r1mFBOHhj0KjZCObNTlQj7WFR5u6d5O4eO61VfofyAW+UR5l0me?=
 =?us-ascii?Q?8koDTiBdcEI7LsvNK5c1FzFGUQZoBqCmhSz5dMBI38u3d4EANGLSFaEahYpk?=
 =?us-ascii?Q?ypqtF5WWB9yfhJREzeKgklheed+W9dRm0bpoU9PKtpimcbdy8HG4DAeHXC9u?=
 =?us-ascii?Q?j5vPS3p3rk4TC9+u0rwZkrnVQzGrQ4SiDcNfvL1hZhSxZH2lKyPH6M31cuRV?=
 =?us-ascii?Q?V2SQDC3zqeP0sJXNym27+QuDt40fCiJU8VoQrQluZKNtS6t6iIZO5Lq7kscW?=
 =?us-ascii?Q?ACpZETV25vtLWHgzCGBTVyODNXQavljZzrBdBD1DS/2xlxlteUHq/DTkfmKC?=
 =?us-ascii?Q?47ntlMGevs6ENb6k9KsTJBpImVRGjlgpa5+Z0cIWfII7BgbUK49q3L3zjfAx?=
 =?us-ascii?Q?0If9/ZRronh3k+lhTKXwAAzylijOsujkdmzrd6QJxdenf7SCkBh+4E1nnrDd?=
 =?us-ascii?Q?1pz4Xfe8GEoZSHQZe7sbZg6K9ig5IMCeAZXHpY0MYsVyhbPN1qjAgY6JXEav?=
 =?us-ascii?Q?vPDR8C1zWJ0W9aTFx4sREqX4For5KijMiuqQ9vS3YFszz+VCnRe/BixpKAx7?=
 =?us-ascii?Q?sWfYGHpqsTM2E0nOuv/RIM62NEkzyjj7JSKad8mYEYs+nPQVXLAMOP4drgoA?=
 =?us-ascii?Q?e0QWk9NVWkVCG5tmWPhSffHGelbx7a/W8MLhpB5DUgeG1GUaRG1Fd7tgglMT?=
 =?us-ascii?Q?0tVhs6rcojZAg+jfClnxcv9YWOkCPSDb+KgcMS327RmgU549qDkFAoR/Jbgy?=
 =?us-ascii?Q?fEaV5lRDBXToOM6+3mpCn4P9wSM9TfXumWZxA9KBOe2j3pC13AofVmNSSuZ0?=
 =?us-ascii?Q?JXI5oXBVFBW9Zf/uX6lvIgCRv168SAqWVUQ7S/UriQmvDjLAPsTZp9KhG5LH?=
 =?us-ascii?Q?I+PWPSfnLewEOcpJF/l6FY0NX+0EN4/DqnXK5BXFBCsMKCWqMJb29CrPSbwt?=
 =?us-ascii?Q?YYPUFdVk8kqYCWQWjEaIksjSM5F/N1q+2TqBdWPXIuLi5Yb56M2xLgOfGzgT?=
 =?us-ascii?Q?ZBSN4PKduVO4zs6pCnAEZammdYHbjchXX+f347VOmCDSh89VdjsIyug+bnQH?=
 =?us-ascii?Q?bdipE/8sg4jCMrBI8hWumLJyIrPyrJW9PV0ykNHq4/hvXGMvXbMEuPJKP3Yd?=
 =?us-ascii?Q?dBRlGmRu+Wv4l/bhTl6DxTNBeqAEMyE6kLOw0rFnDPSalx1TpVGVzxDkIrf7?=
 =?us-ascii?Q?tEYHSfJA3NhI7319bASPPkVzngAbq0DCCwIUIPGlh3GbiILyhCcI/+6xE66d?=
 =?us-ascii?Q?+JfApX8qwPxcehn8tw/OQuDgRYAernSclonfAv9NbmDNPnF48YBBKWSptLR4?=
 =?us-ascii?Q?5YtvO/i3OQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87b03cc9-d6a3-4dfc-0cdf-08df6646788d
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 07:28:17.0231 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ko7qsd/FqOU5C3CMbyns1BujT4uv3Vuo86zWiuNsQml8wQ3s8E56hZLrFTeiDQDeY/TTRoESh74eoECZo3WNQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6373
X-Mailman-Approved-At: Wed, 30 Dec 2026 13:48:30 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tze Yee Ng <tze.yee.ng@altera.com>

This series hardens the per-mode PHY/controller configuration handling in
the Cadence SD6HC (v6) driver and then enables the UHS-I higher-speed
modes (SDR104 and DDR50, plus eMMC DDR52) on the Agilex5 SoCDK and its
013B and modular variants:

  - const config tables + per-call copies, so device-tree overrides can
    no longer mutate the shared defaults and leak between controllers;
  - named enum slots for the PHY/HRS config tables, so reordering or
    inserting an entry cannot silently reprogram the wrong register
    (no functional change);
  - program the PHY control register (0x2080) on every speed-mode update,
    deriving its phony_dqs_timing field from the SDCLK/sdmclk divider
    (matching the Linux sdhci-cadence6 driver) rather than a fixed
    per-mode or per-board value;
  - add the SDR104 (emmc-hs200) and DDR50 (emmc-ddr) PHY timing for the
    Agilex5 SoCDK, 013B and modular boards and advertise the matching
    sd-uhs-* / mmc-ddr-1_8v capabilities.
---
Changes in v3:
  - Patches 1 and 2 unchanged.
  - Patch 3's phony_dqs_timing is now derived from the SDCLK/sdmclk
    divider, matching the Linux sdhci-cadence6 driver (keeps both trees
    consistent and drops the Agilex5-specific constant).
  - Patch 4: consolidate the 013B UHS enabling into the -u-boot.dtsi
    (unmask sdhci-caps-mask, drop cap-mmc-highspeed), raise the eMMC
    DDR52 read-DQS delay to 0x00780000, and tune the modular board's
    read-DQS delay (cdns,phy-dll-slave-ctrl-emmc-ddr = <0x18>); drop the
    removed cdns,ddr-phony-dqs-timing override.
  - Rebased on u-boot/next (the MDK board dependency has merged there).

Changes in v2:
  - Patch 1 unchanged.
  - Drop a double blank line from patch 2.
  - Patch 3 derive phony_dqs_timing from the extended-read setting instead
    of a fixed per-mode default, and the override moved from raw
    cdns,phy-ctrl-* to cdns,ddr-phony-dqs-timing, plus the expanded commit
    message.
  - Patch 4 drops the now-redundant per-mode PHY control overrides and
    express the modular board's DDR read-path value via
    cdns,ddr-phony-dqs-timing.

v2: https://patchwork.ozlabs.org/project/uboot/cover/20261111085056.15418-1-tze.yee.ng@altera.com/
v1: https://patchwork.ozlabs.org/project/uboot/cover/cover.1787710268.git.tze.yee.ng@altera.com/

Dependencies
------------
The device-tree patch (4) extends the .dts/.dtsi files added by two
Agilex5 board patches:

  "arm: dts: socfpga: Add Agilex5 MDK external GPIO expander support"
      - merged in u-boot/next (commit 712fafe42e1e), not yet in master
  "arm: dts: socfpga: Add Agilex5 E-Series 013B SoCDK variant"
      - still under review (Alif Zakuan Yuslaimi, series 522479)
        https://patchwork.ozlabs.org/project/uboot/patch/20261201015424.6098-1-alif.zakuan.yuslaimi@altera.com/

Basing this series on u-boot/next satisfies the MDK dependency; the 013B
patch still needs to be applied first for patch 4's 013b-u-boot.dtsi
hunk to apply.
---

Tze Yee Ng (4):
  mmc: sdhci-cadence6: use const PHY config tables with per-call
    overrides
  mmc: sdhci-cadence6: name PHY and controller config table slots
  mmc: sdhci-cadence6: configure PHY control register per speed mode
  arm: dts: socfpga: agilex5: add SD/eMMC UHS PHY timing

 .../arm/dts/socfpga_agilex5_socdk-u-boot.dtsi |  12 ++
 .../socfpga_agilex5_socdk_013b-u-boot.dtsi    |  26 ++-
 arch/arm/dts/socfpga_agilex5_socdk_emmc.dts   |  16 ++
 .../arm/dts/socfpga_agilex5_socdk_modular.dts |  17 ++
 drivers/mmc/sdhci-cadence6.c                  | 156 +++++++++++++-----
 5 files changed, 184 insertions(+), 43 deletions(-)

-- 
2.47.3

