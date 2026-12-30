Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E9E606A335
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CjRAETaf;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=If+TScJ8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 30B1580BBD;
	Wed, 30 Dec 2026 13:48:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bl2-fzC95oAr; Wed, 30 Dec 2026 13:48:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 46A3780BAE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798638526;
	b=MkDTG3GYCVpDS4A+t88XKO5RTf+jvuy+9/NbVFnD0+wFNJspYl/b7IbSGD4OODsh3Ns7
	 5c7jYzxGI0QhdIvjluPmFAuNaImNT9vjw7TKGy0mRZNwIg6FGRAMabRl7r/xyLC0avxsn
	 QLCKdO/7kBcqxAQLM+ruxsvjO1N0wn2KkPs7cAVPCu2+M/Lr+ZvKNHtKJAU/fOi5e8ti3
	 SCpUxOdcUL7PkZfsvKEzifMlsbVBLsB5oUuF+LTtILCYxsXtxKg9Dc3aXizGp9S+TB7/J
	 KmtPhUFqjpZcQNi6295c+S1rDKgHjk5NCrZlMyFS0dqwvYO5igZIhw9wdFB5teIHDmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798638526;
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
	bh=rX2v+JXT+3tBmGu2TPQIvnHK4zBV//WgmemipEpgJN4=;
	b=i4+4xr6of9A01xolmHn8fxvM7K7F3lxAVolUGNAR0yEnv937hJLgpLOGP+6Rk7dpP2L6
	 LLYvsY19Vr59syeWe2xIbBf3wCQ72FkX/Rih1LbZaLLrmZ4ROdD3GkbUw8K/06dQCScnE
	 BQoEd4w8AbsaS/smVW4MscjSfkyQdeTdnLP0nveRJXgOskBSsAZ/6Rd6ztquL/VccJMGv
	 ezOV/DQcw1hw0TgkEryh37YduhkDPGkCq9mcbPEoSGhiwRDyDb+9r/RqEz2x1oTYJhGYV
	 hTsyaLen/DKoSwJQ1FHnKhzNuiccO0TSv2TVsBcBtaMbixI4j/Zl1me8q6nDhpDdfBQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=If+TScJ8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798638526;
	bh=rX2v+JXT+3tBmGu2TPQIvnHK4zBV//WgmemipEpgJN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CjRAETafPwtjMYcbpAQbA7XvBHu8FIj1jlu90cJ0L8Q7vNiTtqIxvcpHAY0WGmYsG
	 D807WrVnd+pnFrPUjK+TiZAiHZtPKqNXaYInUDBmUB06c5sO3LfnDiEGU+mopxaYp5
	 aAfGwNm2uYBxoRGD6/B6aVgveEx/Z0AgkjhutVdtacjack2JkbgJucJIqk4laBtyeS
	 PWwFckRA97sJ/w+XqIR0fi4bcTIS6snRlzTVs0ZjXlrOqJ2SeQeBPuCu1A8qW0mnL3
	 wAbdjkDciyuelxKnCvWSC1MXU1a+oPn4/H/GTSesgIonr17fRC4VibJA+TXz/F7PSs
	 /1pf2ktU0sh/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46A3780BAE;
	Wed, 30 Dec 2026 13:48:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F712DB4
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 25CDC807B8
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zlzHwxOmAJEW for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 07:28:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2E739807AE
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c10c::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c10c::1;
 helo=sa9pr02cu001.outbound.protection.outlook.com;
 envelope-from=tze.yee.ng@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=If+TScJ8
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazlp170130001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10c::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2E739807AE
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rX2v+JXT+3tBmGu2TPQIvnHK4zBV//WgmemipEpgJN4=;
 b=If+TScJ8pHXA59uykzJ/1bfA+phvHQaoTGsMUM86nDzYQPejL5LVgCGJi/UOzBh55WdOToeCgn3uEvRrIyDZ04qm8zF43MvsEZo4Cr3bwbQkUa9vBfPDRciT8QW5AXxQo/teJ4L3tpmDeHDPmhrOQ30S4eFpMAOY6X1d+ZmWgemNJY2afQVc9VUuI9GnVYuNyzt/PKnlw0cVpNnh6hekzFMG5dBAWxawS8KPmVYIda+xddkQx0xz2M56EP1/DKV07gK6qJiozHE87xQ4wRgC0kXmL20SLJY25LJmHopw0wAxM1wv9j2raEGPBtdcvx/vNM8100guS/EwGn1ZmfWhig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by SJ0PR03MB6373.namprd03.prod.outlook.com (2603:10b6:a03:38c::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 07:28:26 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 07:28:26 +0000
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
Subject: [PATCH v3 2/4] mmc: sdhci-cadence6: name PHY and controller config
 table slots
Date: Wed, 30 Dec 2026 15:28:08 +0800
Message-Id: <20261230072810.2360280-3-tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20261230072810.2360280-1-tze.yee.ng@altera.com>
References: <20261111085056.15418-1-tze.yee.ng@altera.com>
 <20261230072810.2360280-1-tze.yee.ng@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0078.namprd03.prod.outlook.com
 (2603:10b6:303:b6::23) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|SJ0PR03MB6373:EE_
X-MS-Office365-Filtering-Correlation-Id: 83c3c2a5-b76c-430a-db5b-08df66467e08
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003|55112099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: n19A80kT0qUIptqh2PUIQ/1GutdLkQ90jOWx/Bb2yYzbI139zOPZsW0GEhsgp/tmNiuiKAKOVvbEmJ/Ibjj3i/7/3YZP5c0/aT+I0eIyXs55USggYdw08KBpDFVtEgnlD+qSnpzW5VuuQLxBSczYJtQcTxIAtV872X59DuR1tQ3oppQGNnyyUpumjDojblPWtEGaVSbYcANMIuHSoAOOJYuopjizZ/3Dh26Q6itd4VBJcJrdvroXfvoZN+Z73mgzeQj2UmJ9PTKiI0FhXqDoF99R0Iw0WUnoYaGB5l+ScZQaQG1y2rSgA8PKLYowFYl0BzUk31rlcbOvVdjlmDMC4/sdtNq/SQNaSRVoezLYzxCnYw3kUFScv2V8UFK34PG7repOXGQzekQTknUq0YlX3bt81VuB3AHLY69ryVN3DW3P5Rjln+HZWA0p9gmFHETUpzvbsg3lOXQquwN8bFHVnvJaaCwh921uc9RtQP+umhRydgxJZwjgpj6+i/Sb9TxvIOck83Mo/AKCKGzG9XRHXGLPi4RLco231XYYq1Ad/rPjPqVveDw1EtC3iCHIYjrtPTALZ/6XdmKnrUJFdIUGdQzE3x7/Q+TYEv0PPh3amlBbEs7uv8C9IKQ8+cr/to0A7EUaeKtMY/uOCKdpgUipKzOxR8EtG3gJH0vtqlcdB4I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR03MB5950.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(55112099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?D0MSPbPUkQufpVxPWC5nNVFG/HGuhdwd/oJISla4hEGOwwWIY1kln5l2t+H5?=
 =?us-ascii?Q?DwHTK7AN0IHN1XuB/DLk7rpUTexupoYNNpbaDAxocTKnaDAn6E0R6CGHp/g+?=
 =?us-ascii?Q?BLncWbT4fYVD4u2gDaDoVEQObQVrH2QLkMz8LDy8WuFG25yyeTxzvBjzTgSB?=
 =?us-ascii?Q?M7DtIh01FJbRmJe7svjz4N/Tr6/93yxsVluT+wR2sl8L7ucd0+C9KrYUsHZl?=
 =?us-ascii?Q?jlikVscwxnNzbyad9yO/pU7qE3XUMUDdILBQfmMmBIKKDYlJQug0eVRCT10m?=
 =?us-ascii?Q?ZzABUUrWBv7mdI5EyV8YVCCSAZyRq29LhdE4jsE7Ha5s50Bo2FxouuN1ySs/?=
 =?us-ascii?Q?s3dhqyLNJr/fTZ/5pvZEahwKuS5t+T8ciB3ZAMjG6gRbGrB1k4ZB1VQZ5OTX?=
 =?us-ascii?Q?gEd/YItOU2KQtwvDy+CCQ8bu4fVPEXnCURu6DKgY4RBnWR54D/ObqRkOLTjw?=
 =?us-ascii?Q?7QBcdogbZw1sMcAXKdDu5jJUvvCN0r72BB7ucdPJdH9Uew7KLAKhuxJTeaD+?=
 =?us-ascii?Q?Owqa9Z5XxwyUtS6Rj98ntqO8LU47XWEgcyaH2XNHj+Dike8BSWgkF0jz8d5U?=
 =?us-ascii?Q?1H0vRLum+uA2+/0+dM2MinDXIjxCXOIiAAKCFkF3wHK3JdVVMwx6PTkb7xc9?=
 =?us-ascii?Q?ik8A2wB+oOWp/9Pa50+NrFe/TORp9Mi34nLiE7Tg0QVIqeelC7015XFdvuMB?=
 =?us-ascii?Q?CDPg6+FEHXGM40uVu0/ebrLKmznxzX/4dE+i+6OCYLkE/xmQnnWh2iiFqNO4?=
 =?us-ascii?Q?G1qh6cKBreLrPjz7EAFnbl/rAOm01FvE7tdfhIzKeIB+d4vyhY8CsI2DVT1w?=
 =?us-ascii?Q?KfDvUOUgFiJffuL0QTz6ty0c3KLVJTsusm5d5kU9tisZQ83+duKWS6CezfcC?=
 =?us-ascii?Q?X0Uqw84xKZGbaAA5S9Z3+MRYiZUCiwDaDGbsv1qdTJUqFB6hBm8G3M6hSIZ2?=
 =?us-ascii?Q?b8FwR/qKl8fh92O+G6mFEscZbAaASq/p52Y9OZKfwtDpe4gHIdgsQlzRDN2P?=
 =?us-ascii?Q?pe/6haqM5W4rWUQC54uV0G0CJZ7rLVV031hfsF6OUHx9a4l4AX93dCLYI5R6?=
 =?us-ascii?Q?HxzW99DsKNd6T3W/55qgT3Cm5CrDTiVIwr0F6TvtnWk0GAkLEA5+7P0AqP3P?=
 =?us-ascii?Q?WHP2kXufa+h+rKOrIAvV8LKIKy57pWBZI58z1RgTN3IalSFDefINGXH7d6bH?=
 =?us-ascii?Q?iPkclsYUHX+owtyAchWlnvXbqPfmqXwTJtGLZngRW+fB5L5wOZ5QGUoQkgu6?=
 =?us-ascii?Q?n3Uu0zKaAKOr3jUxm1obV3UlRRlITT92+3njO/t3u9e0/m+CmopwzucbJMwn?=
 =?us-ascii?Q?oHfXvkXwQJ4m2XzICmApuY9BJbxO1TAEqg9m6xnEUymCA3mP0Pe13HNoy2rb?=
 =?us-ascii?Q?rYdEYM1WuVawLH5yz5MxLRSVXitYKVmEkDrkoVjYFd1XpG6z4ZjYeAkVMpHj?=
 =?us-ascii?Q?CqSuJnSoRwDD/n7V4PVLChSatLN250wlNzkXhB8OjxBREy//OTG29Y3cTR5k?=
 =?us-ascii?Q?8Wsf/A/filV9Q+7az7n/rd595FVqSHrM/KzvqEE4aNB11rrASISRa/JiWWlT?=
 =?us-ascii?Q?Hfh4QShrEAwo1fnJMvjKyIYOI84KJXT7KPs3ZTzIMvdJxWd0Cu6hRgDzUs15?=
 =?us-ascii?Q?pfokwfoJ4XTojvotU+B1Rgl8YefpCwktE+92JYgYPSe9APyxwAoCQP1Bf8ES?=
 =?us-ascii?Q?BHB5JeFwmtdgUps19VWXsTfYo1+tBcFbmuDekTzpkho0K7TBSAPhXOiY9hyo?=
 =?us-ascii?Q?Sjg/KEqXiQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 83c3c2a5-b76c-430a-db5b-08df66467e08
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 07:28:26.1196 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DpHklompDDTeNdDQ55rMrzkLRTJj5bpDpzEe8GxB/ymwsuvUQ0IRlzCI6fT+qqCNhPPuKDg2KMFc41KfjazSsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6373
X-Mailman-Approved-At: Wed, 30 Dec 2026 13:48:31 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tze Yee Ng <tze.yee.ng@altera.com>

sdhci_cdns6_phy_adj() programs the PHY and HRS controller registers by
indexing the *_phy_cfgs[] and *_ctrl_cfgs[] tables with bare positional
constants. This is fragile: reordering or inserting a table entry
silently changes which register each slot programs.

Introduce enums that name every PHY and controller configuration slot,
whose terminators double as the table sizes (SDHCI_CDNS6_PHY_CFG_NUM and
SDHCI_CDNS6_CTRL_CFG_NUM), and use those names when programming the
registers. No functional change.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v3:
- No change since v2.

Changes in v2:
- No change since v1.

 drivers/mmc/sdhci-cadence6.c | 54 ++++++++++++++++++++++++++++--------
 1 file changed, 43 insertions(+), 11 deletions(-)

diff --git a/drivers/mmc/sdhci-cadence6.c b/drivers/mmc/sdhci-cadence6.c
index 513101f165a..8f9d9ceca3d 100644
--- a/drivers/mmc/sdhci-cadence6.c
+++ b/drivers/mmc/sdhci-cadence6.c
@@ -58,8 +58,6 @@
 #define PHY_DLL_SLAVE_CTRL_REG_READ_DQS_CMD_DELAY	GENMASK(31, 24)
 #define PHY_DLL_SLAVE_CTRL_REG_READ_DQS_DELAY		GENMASK(7, 0)
 
-#define SDHCI_CDNS6_PHY_CFG_NUM		5
-#define SDHCI_CDNS6_CTRL_CFG_NUM	4
 
 struct sdhci_cdns6_phy_cfg {
 	const char *property;
@@ -71,6 +69,33 @@ struct sdhci_cdns6_ctrl_cfg {
 	u32 val;
 };
 
+/*
+ * PHY configuration slots. The enumeration order must match the entry
+ * order in every *_phy_cfgs[] table; SDHCI_CDNS6_PHY_CFG_NUM tracks the
+ * table size so the two never drift out of sync.
+ */
+enum {
+	SDHCI_CDNS6_PHY_CFG_DQS_TIMING,
+	SDHCI_CDNS6_PHY_CFG_GATE_LPBK_CTRL,
+	SDHCI_CDNS6_PHY_CFG_DLL_SLAVE_CTRL,
+	SDHCI_CDNS6_PHY_CFG_DQ_TIMING,
+	SDHCI_CDNS6_PHY_CFG_DLL_MASTER_CTRL,
+	SDHCI_CDNS6_PHY_CFG_NUM,
+};
+
+/*
+ * Controller (HRS) configuration slots. The enumeration order must match
+ * the entry order in every *_ctrl_cfgs[] table; SDHCI_CDNS6_CTRL_CFG_NUM
+ * tracks the table size so the two never drift out of sync.
+ */
+enum {
+	SDHCI_CDNS6_CTRL_CFG_HRS09,
+	SDHCI_CDNS6_CTRL_CFG_HRS10,
+	SDHCI_CDNS6_CTRL_CFG_HRS16,
+	SDHCI_CDNS6_CTRL_CFG_HRS07,
+	SDHCI_CDNS6_CTRL_CFG_NUM,
+};
+
 static const struct sdhci_cdns6_phy_cfg sd_ds_phy_cfgs[] = {
 	{ "cdns,phy-dqs-timing-delay-sd-ds", 0x00380004, },
 	{ "cdns,phy-gate-lpbk-ctrl-delay-sd-ds", 0x01A00040, },
@@ -266,10 +291,14 @@ int sdhci_cdns6_phy_adj(struct udevice *dev, struct sdhci_cdns_plat *plat, u32 m
 	/* Switch On the DLL Reset */
 	sdhci_cdns6_reset_phy_dll(plat, true);
 
-	sdhci_cdns6_write_phy_reg(plat, PHY_DQS_TIMING_REG_ADDR, phy_cfgs[0].val);
-	sdhci_cdns6_write_phy_reg(plat, PHY_GATE_LPBK_CTRL_REG_ADDR, phy_cfgs[1].val);
-	sdhci_cdns6_write_phy_reg(plat, PHY_DLL_MASTER_CTRL_REG_ADDR, phy_cfgs[4].val);
-	sdhci_cdns6_write_phy_reg(plat, PHY_DLL_SLAVE_CTRL_REG_ADDR, phy_cfgs[2].val);
+	sdhci_cdns6_write_phy_reg(plat, PHY_DQS_TIMING_REG_ADDR,
+				  phy_cfgs[SDHCI_CDNS6_PHY_CFG_DQS_TIMING].val);
+	sdhci_cdns6_write_phy_reg(plat, PHY_GATE_LPBK_CTRL_REG_ADDR,
+				  phy_cfgs[SDHCI_CDNS6_PHY_CFG_GATE_LPBK_CTRL].val);
+	sdhci_cdns6_write_phy_reg(plat, PHY_DLL_MASTER_CTRL_REG_ADDR,
+				  phy_cfgs[SDHCI_CDNS6_PHY_CFG_DLL_MASTER_CTRL].val);
+	sdhci_cdns6_write_phy_reg(plat, PHY_DLL_SLAVE_CTRL_REG_ADDR,
+				  phy_cfgs[SDHCI_CDNS6_PHY_CFG_DLL_SLAVE_CTRL].val);
 
 	/* Switch Off the DLL Reset */
 	ret = sdhci_cdns6_reset_phy_dll(plat, false);
@@ -279,7 +308,8 @@ int sdhci_cdns6_phy_adj(struct udevice *dev, struct sdhci_cdns_plat *plat, u32 m
 	}
 
 	/* Set PHY DQ TIMING control register */
-	sdhci_cdns6_write_phy_reg(plat, PHY_DQ_TIMING_REG_ADDR, phy_cfgs[3].val);
+	sdhci_cdns6_write_phy_reg(plat, PHY_DQ_TIMING_REG_ADDR,
+				  phy_cfgs[SDHCI_CDNS6_PHY_CFG_DQ_TIMING].val);
 
 	/* Set HRS09 register */
 	tmp = readl(plat->hrs_addr + SDHCI_CDNS_HRS09);
@@ -287,20 +317,22 @@ int sdhci_cdns6_phy_adj(struct udevice *dev, struct sdhci_cdns_plat *plat, u32 m
 		 SDHCI_CDNS_HRS09_EXTENDED_RD_MODE |
 		 SDHCI_CDNS_HRS09_RDDATA_EN |
 		 SDHCI_CDNS_HRS09_RDCMD_EN);
-	tmp |= ctrl_cfgs[0].val;
+	tmp |= ctrl_cfgs[SDHCI_CDNS6_CTRL_CFG_HRS09].val;
 	writel(tmp, plat->hrs_addr + SDHCI_CDNS_HRS09);
 
 	/* Set HRS10 register */
 	tmp = readl(plat->hrs_addr + SDHCI_CDNS_HRS10);
 	tmp &= ~SDHCI_CDNS_HRS10_HCSDCLKADJ;
-	tmp |= ctrl_cfgs[1].val;
+	tmp |= ctrl_cfgs[SDHCI_CDNS6_CTRL_CFG_HRS10].val;
 	writel(tmp, plat->hrs_addr + SDHCI_CDNS_HRS10);
 
 	/* Set HRS16 register */
-	writel(ctrl_cfgs[2].val, plat->hrs_addr + SDHCI_CDNS_HRS16);
+	writel(ctrl_cfgs[SDHCI_CDNS6_CTRL_CFG_HRS16].val,
+	       plat->hrs_addr + SDHCI_CDNS_HRS16);
 
 	/* Set HRS07 register */
-	writel(ctrl_cfgs[3].val, plat->hrs_addr + SDHCI_CDNS_HRS07);
+	writel(ctrl_cfgs[SDHCI_CDNS6_CTRL_CFG_HRS07].val,
+	       plat->hrs_addr + SDHCI_CDNS_HRS07);
 
 	return 0;
 }
-- 
2.47.3

