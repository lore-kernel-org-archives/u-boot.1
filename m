Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CD6606A32A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I88TssWw;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qoUIpAX4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3485B4059B;
	Mon, 30 Nov 2026 06:13:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CcVpnhVVc8Fu; Mon, 30 Nov 2026 06:13:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7BE8540595
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796019232;
	b=KsYJuxNLAR8DiQgVQY0Kc1uLbRI+Xj30vu22u5kEpjdCqhYh0ahw7UqNn3v1Lm+8uVeS
	 xa5vD/+YODZigdAhqrAPo3rmvgaAbkFD5+J1e0A8f5b6kkg5oePWk+BhxJxRQNj7UV/IM
	 Z8sLcR850bH6TchOLsjQBOuEN2yK9HD3QoyOdhSiAxfQ74Tzwg9wLdBgnz2p9eLMF5sI1
	 x7Td8LJthQjUCuBdvuLWsdSZTDHKfP93kLKHUjEn/8AWoW3QDQkWFInzBhKetUTCVRKMY
	 ZnaDIQlYTTHHov5hxivsheWJ+n5sdvORnb4Bmi9EPg64WnlSrGXqqQuuoIaUrwH3MzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019232;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0CG+BpqWlRaObUicWbGJ5/W6eI2igNmGHHNLAyw9IOM=;
	b=BQhR7BJRV2ZhdC7yX4dgvL5Sgid7f72z9argLAr+B8RVVtybhR+pHj/OcNZO3mWoM6gZ
	 5gZxZx30Vr04TjD7vXgQ0zdi5+ef3+TKfzI48W1ydYzl81/QihtpJgWtO852/zDI+95qX
	 d8iqPScl6MH7wmYm/i1JgsZPef2R20dpiNPcFjaWmgHb9g7P5MGCgRsOaqpbU6o0ZRsOT
	 xs3d0yeowF7ifmksvYD3khobH8P8p51xxfXCdWfezDmynPIb5UNuJZe6hMC1qE3/9kS7F
	 +tfT/A0v9NTfexjljLmXHz3MjirWrGl/HCNH+D4H2uEdVW4NuadW9xoc17GlzXIi9bA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796019232;
	bh=0CG+BpqWlRaObUicWbGJ5/W6eI2igNmGHHNLAyw9IOM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I88TssWwMlXfBUp4iAhDQqoYtHv+stjfGITGra9g7oFFbUWWJohSdob71l1ivstDc
	 je7wo8S79wzFPv8nbqdIxhddKnQAORzBcxqmltDrZmfQ3ZjSbhMMe+ugxFV0pd2uwe
	 eK+UDrGfxFlPl6kpRZORGvFE6Beh+x3N6d8BU/sgwepiW73mRfG4kaf2iy8Mfb1APZ
	 d/wmBCWK5Vo3P6Tu7gD+zyjH1tbdKRR3GZgtVmHoBMUmNN4DtprQN9SQaWt65kOmnk
	 FMdanW2fe7jWdF/vFkS3MJyzfM34KyPJO3vDTBdiLAOQxW6dKR1tLX8fBz8tggB/i1
	 kzzUN8Sc+H7tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7BE8540595;
	Mon, 30 Nov 2026 06:13:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E9DD7BF4
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:13:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CFBA380A54
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:13:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kuBJg7b4R6mH for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:13:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D10D780A88
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qoUIpAX4
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D10D780A88
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0CG+BpqWlRaObUicWbGJ5/W6eI2igNmGHHNLAyw9IOM=;
 b=qoUIpAX4fUv285+1lYmX7vVm2qorSffnVcR22c9fsDEi7urTcycQiSoSQVyDMkhh6XCUOp28hLkLVioleBzi+J2J935uMLEiMNGElIfTgVVa1UU7sx1pbUshwE5E4XyBFpHkTzoeZhnD8oIXUv9TW2IaW/TxNhoupOmZwLFP9SWqWQ0ODorxThMmEyVY2Y6wPupKA1ROSPAz91BFY5W7u6AwYrk5Al3d89KCa5x8ilFqZ7vaiAx8C7Kz3UYmzUtXyFQp1W7Sh0aaBS2wD5R8VcWrtIPymcaX7u3RzaLnkYQz/nV2CAedJHydXk3onZj8QFTvLyjPh+5Q+7XexMyuaw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DU6PR04MB11086.eurprd04.prod.outlook.com (2603:10a6:10:5c0::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:13:44 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:13:44 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: ye.li@oss.nxp.com
Cc: Peng Fan <peng.fan@oss.nxp.com>, festevam@gmail.com,
 u-boot@lists.u-boot-project.org, peng.fan@nxp.com, uboot-imx@nxp.com,
 alice.guo@nxp.com, ye.li@nxp.com, francesco.dolcini@toradex.com,
 emanuele.ghidoli@toradex.com
Subject: Re: [PATCH 2/2] imx9: scmi: Extend early DDR mapping to cover U-Boot
Date: Mon, 30 Nov 2026 14:10:34 +0800
Message-ID: <20261130061035.110364-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261130024935.1548157-2-ye.li@oss.nxp.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0017.apcprd04.prod.outlook.com
 (2603:1096:4:197::15) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DU6PR04MB11086:EE_
X-MS-Office365-Filtering-Correlation-Id: 6fe8aab4-f30b-46a2-1f72-08df4ea9169d
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|376014|1800799024|23010399003|366016|11063799006|6133799003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: lTZNLSwfkme9vGZV7Y+dkvzmE1sTc3Qwb/cVVFj4OBTVNiCAIlxbfXXONxTNEeeEiwUkSGko6abvDNOYCCInqq9GeZyrTaWMWf7JxjbJArd80Ar1uMcV3uK0kqf2si9I+ukgVNwLnpoP+Os7AZfG38NBLRqsU+n5Z2OR2Jdde2/ODcxMDfJfYe3RBgAG/JVqpqfarpUzWarbHHD9S95cRd/TbHy7QM9SnL27hPHXB/SriUvHfGho7G7ifBxsYUzoJEcTEihjsHte0Xp8LUQM2nMVcU4cVtXShidwH9YUSp263OclrzaCxDXw6lT8tUmD7+W4nVRfjh2fVZYPnoX/S0fvA8qswKWEYXPAwPNNyl6GRp+T4tAjQV9z6LaUUW8ICk6OZ2OMF/Qv3GJLLyi1IIn+/6DraVCGOJPjPjvk9sl8f6xzDzN4zeJPXNBNPG7HHmu23UHauAxG+54OSnbT6ir5ZJ11omjSKeFHHrQT90WYbMB+Gcta3KIQY3wRskHXpsSpclP5Wpdr/LX3N2Q8FqgmyCOW7rzrayOpz8cR3I9eqF6ZktQNtRVl6qdf9TJbStEJsk8UKODpCi5PEQsVequRpLSrDCkHnN5AilT4IIdBnET6elzLuCna99ilzCcGJV3khOdk4dcGCNm6v7krM6ZOpEFeBUu9a1MTcC5Bi+k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM8PR04MB7874.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(6133799003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WaseJnNDcj2Nax5bWHvcghn2Hlwt15HA4qCI62WfLRFrsHJNv6w+ajrIkltj?=
 =?us-ascii?Q?albk9XDRB6YIeSUvdl6DeNUH6zGCH2vGLDB1jzZwU8UnOJtKgeTZ5IsLsohl?=
 =?us-ascii?Q?kFXqlZ95jQuAU3FBAwgveuodZLmwpKtlECr0ZQskGft45ALflg5DqMGFsGl7?=
 =?us-ascii?Q?pOhuXLYJxRl+6TTaKj9pArvLLDNH2iqnqeja6DcskebdXrSFxY10NrGnC6j3?=
 =?us-ascii?Q?FijhtUyL+kla+pBQlnjQzlkh4SUproWhu6LHSYMs2Q+2UjTn/kUKK3/w+jco?=
 =?us-ascii?Q?CZXdJy2djiVaXLgrWbFXhILO/0Qgjo1oj/MW6P5ObyJA3poIzpGPStqN8fwS?=
 =?us-ascii?Q?947bwln3zWbDUeWujJMNQEhhiCcRuI84KFr0UNbAO3HjUgIFTQ/h+HyG8WV3?=
 =?us-ascii?Q?YGyWQNclunU65A7HsUDSzxCW0KyeS9GiknB/1+nPbbJBPt7EHRnnbVIJWYYA?=
 =?us-ascii?Q?Mk1vZT5cRmsLVxZV6Agzp9qsfTD1ythjmdyY57nDvOXUH6hNejOYHT5QWLMN?=
 =?us-ascii?Q?l24FcPqoNmvQ6mAaJZqkbXgavoL5wVeCEOl/MasAn6XqaBCBmelbMMtE79uX?=
 =?us-ascii?Q?cS3Tw1ZKU/gkX/cIdHTh0dCW6bsYXbsgV2Am4uKbmOk5Whtzkmwo0AYe32rz?=
 =?us-ascii?Q?OJZnJotffvbNZMjYvhbPjTHrPFjdYScSQHmpxJ0iC2fOD0g8nRHOzT5FwMe3?=
 =?us-ascii?Q?O4w3fdKa4SMjhcD+G8eaDLxBbO7hwa5UWeGJC9/Ev0VrmxDNJCeS/ZCOz3Lr?=
 =?us-ascii?Q?WeLlgc+PiCgnpXveR0WPjjQHJfJW7t+TMuKlkO6Ce4SZCkoklKPWueO9hPOh?=
 =?us-ascii?Q?JsJPWWbTK6LQjh6Bn87HOcr9rvGsIwY0rKH4Hs1D3diwIa2E1CLBcQ1NntzT?=
 =?us-ascii?Q?w5YrzbEca+k4FCYtQkhYlNICYMmfmMDcQSFwxblbEjsg8SOhEFVafg+iHw7Z?=
 =?us-ascii?Q?LghcjqosX5JikshCKqcqb+/St2u0CfhQJVjQfR913rwbIBMMDzWxoA1Rwnr8?=
 =?us-ascii?Q?iaOD4RtVGLu0vmZho5KZHETTkOde6Czh2l/8aEyVv7zAongViRHgLYPNR8A+?=
 =?us-ascii?Q?hK3sI8Zw0h4L1xzejVCRgV1TA27R+OKAEyX566mQv/U2RZPFNvqUQkEE79/H?=
 =?us-ascii?Q?GIOgOlBA3P+0zITUa1dczAO0139OUfDvaprj9G/+KsHvxZ6/fEeoC4BXR+K8?=
 =?us-ascii?Q?Z29dZR3QajkG9f5IKJCMqwPZgb8rKCoI14QV26tGSqNJ99baTWIgVrc6RLzs?=
 =?us-ascii?Q?C3NX05Z5WP/n7X2iI7Em3xLbwNGv5uhfDCMz5O9f1GaYLqAhs8iv+U3aF0kV?=
 =?us-ascii?Q?Ty/OvszvmaxAe0FNV4wWCjvC8Jsv4WK8m/NsPQmDXyCX1SCBfo5zYaxI3wRn?=
 =?us-ascii?Q?chKJCNMBMZ2HkVHs99jDC0ssIWRUF8sl5y7XmVs/OftvvFHRLkzped0q5E4n?=
 =?us-ascii?Q?+yCmMuTBCjzXBWD/5HWlHWVESim3j03OEWX1uBSWBfLA/nbbBqhtVvv0/RL2?=
 =?us-ascii?Q?Wmfvasi8jHVujMY/zbowRflS0WYuS3MAfI0yPCJCTiKemTBT3KMfFjFesaBm?=
 =?us-ascii?Q?pSeRObYGhcPRKgTfbCR5gFPXVZiQirobE8WZQN5xcrC9o6E8d/mJj9/tamcs?=
 =?us-ascii?Q?o5XC/8B7wMmSZjFJ6zpTg8aEM6697rOYtjMHzxAkSl8YVFSMbztbjMyAv8HB?=
 =?us-ascii?Q?xbEV3rJutq2MbC7RIkHDAleJC0oFgo+dJ1QrXI0yXXx+yyv1neO+rI5bjcG/?=
 =?us-ascii?Q?3WTW7g8dGHt/oE1q+k7z3q5WxfMByoykEplrUK2QufkfYx7Ogcci?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fe8aab4-f30b-46a2-1f72-08df4ea9169d
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:13:44.8355 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zLkDhvZWAeE/PQVCKpSJoe9fIHAvnOEd1trqdhYhMqgFsHWm6kHhVU6LFUwGJunCNx4SHe75LO4FDKLN4GZ+6J8u7WU5PUJqYWH0xH68dxfNeM7uf/U67zwFFIzdCVO/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR04MB11086
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,T_SPF_PERMERROR,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 10:49:35 +0800 ye.li@oss.nxp.com wrote:

> From: Ye Li <ye.li@nxp.com>
> 
> The early MMU table maps only the first 64 MiB of non-secure DDR as
> normal memory, leaving the remaining DDR mapped as device memory.
> This can cause problems when CONFIG_TEXT_BASE lies outside the initial
> normal-memory region.
> 
> Extend the normal-memory mapping from PHYS_SDRAM to 64 MiB beyond
> CONFIG_TEXT_BASE aligned down to a 2 MiB boundary. Place the early MMU
> page tables in the final 2 MiB of this region.
> 
> Adjust the subsequent DDR remapping to start at the end of the expanded
> region and update the attributes only when additional memory remains
> within the effective DDR range.
> 
> Signed-off-by: Ye Li <ye.li@nxp.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
