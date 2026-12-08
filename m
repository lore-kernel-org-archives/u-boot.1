Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A68606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 01:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ML6DEHyk;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=byd+ClIV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 23C1D406E1;
	Tue,  8 Dec 2026 01:37:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WPEbC4itB1YT; Tue,  8 Dec 2026 01:37:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C335E40683
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796693859;
	b=KD35ivySmldLMPZSKE/YWKjCRrf2BeXfVNxufLKy7ApEf3m5Yg2EEx8fSojWG5KBgLhJ
	 CWgg4nAHGCEXFC5tiaKQOBoap9gQOa/iX+4xLvrFXwnGyri967qpifSnRNHYRJr0Ld6Ik
	 zRE+sgOCjFyeuJK5XZWR6s9a/xpOhjCP5RAM62cITN2v4aBMIo9F/Cd9mdKOS+aaoJOad
	 Ygacm7vO8tCYuGNjqCb+2adnoHbAr4sA3BYWr5UvSab2bpzfmC+0G7vExv2DHe6SKpbve
	 Ha9g6mtZnWzjDp3E/FrDT3OJVKC6Qfv7laCQRM+rp6aAvYvNmdne8xSi9LJ79doQb9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693859;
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
	bh=QyEj8RuwrvmUgkXexIQDoCcgsDfBzaz9wUegT4bf/vU=;
	b=RgGOrUwncUmbtHFIX9wu2X9PEMSgTcyNnHJZSR6cQnM9Vd87F2b4VHdlJvgG/nZlUhVg
	 KGwtaVLHG0tiCYZjOOuNokPun2M+nIXDWD2KfLfbT1R6/T173lPkRAqAwHfOHrQ+j6d55
	 OHS5zwChWvtxHUvEuLHp2JcOWhUk2sglb7gjJuTqi/I40G5PWFa2kiSZNM6XRbtd/CPX8
	 97b3DMFmjnm4+evmEExyxBZOxk2PwvYefM4W0qi3exUJW6AqdzzfLtUbMFRfIZj8yuoYS
	 0JuGS38ba2VElkByoXisI3ipt+Ro/IK/TOhNFIwc77AhUacja5TXF9EENf5DlVQaEiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796693859;
	bh=QyEj8RuwrvmUgkXexIQDoCcgsDfBzaz9wUegT4bf/vU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ML6DEHykeZD/Rq0jJpqJhMV9zVgv6Ej0ByySZHO69vEGNPxvSN/MvupcQ5zMJ+503
	 MEzD4ijAVuvmgFDM7GWZKI974LhdNBSqvarqbWT04nOLaUnYQWKtqHc5q6vNPWODSc
	 RaKixoZJofMSpkBwPhgKeHDp1mrkJoE2tcNZHuzibzuz0jaRloui23FpCCn9GRiGkd
	 JQHEskKiCXjOT4/XslD4bWlQ3fAMQ/zecq7TcB8CuHywQ6QRdbIOeHV7ZDOc3Q5M9/
	 2oCQxSbCtT9Mj05RzQUdKYjxHdClphD1IUFJZmSbXaqgcFFKqbJWpyxDa5zY8pCmyC
	 Fdv+nh2nTunXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C335E40683;
	Tue,  8 Dec 2026 01:37:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E86782FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:37:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D608760A8B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:37:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9fvg313Fwlc7 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 01:37:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 484AD60639
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=byd+ClIV
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 484AD60639
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QyEj8RuwrvmUgkXexIQDoCcgsDfBzaz9wUegT4bf/vU=;
 b=byd+ClIVCPyT5V2mzIs4G7GUvaI2y7j+3WeQezNQ7kqfpDfolF/SbKGywiCAw7LZmAzvXRUOtrL48fr1cKSFxmNvnFbwmJcoTzQ9eZf4sik+dXBecRrAieMFYm1F9+shqJLq/fmDt1brzU3ePaT9LqKxu/trRmwY9Fdlndki1rOWKA6HbF94QqQm395gm6P5/gKH86z/4Kn6N3h8TOXXa9Rchm7EJHT9K3beQG6PNyW14KTI6lDAgbLf+ZKo0ktn1QYIfeZCu2CtymjOpEsoX/qO8YLaQ0YG4VHCZ8I2oQS3uFpGnjYSWdUDWrstx+rCpLE4Y9GwfFxc086E4F82NA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB5130.eurprd04.prod.outlook.com (2603:10a6:10:14::32)
 by PAWPR04MB9743.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 01:37:31 +0000
Received: from DB7PR04MB5130.eurprd04.prod.outlook.com
 ([fe80::299:61d2:8995:f85b]) by DB7PR04MB5130.eurprd04.prod.outlook.com
 ([fe80::299:61d2:8995:f85b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:37:31 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH v2 3/4] test: dm: add basic SCMI sensor and thermal coverage
Date: Tue,  8 Dec 2026 09:42:27 +0800
Message-Id: <20261208014228.2025706-3-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208014228.2025706-1-ye.li@oss.nxp.com>
References: <20261208014228.2025706-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0046.apcprd02.prod.outlook.com
 (2603:1096:4:196::15) To DB7PR04MB5130.eurprd04.prod.outlook.com
 (2603:10a6:10:14::32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB5130:EE_|PAWPR04MB9743:EE_
X-MS-PublicTrafficType: Email
client-request-id: 30f0b616-d9ae-4b97-b53b-790485b8e874
request-id: a53830f1-c988-4c36-a8dc-08df54cbd326
X-MS-Office365-Filtering-Correlation-Id: a53830f1-c988-4c36-a8dc-08df54cbd326
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|19092799006|23010399003|366016|1800799024|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|260925021311599003|260925022911599003|260925021911599003|261028144727099003|10067099003|56012099006|261102123227099003|261021133027099003|261021121427099003|261026140227099003|261026130827099003|261021135927099003|261021130227099003|261021123027099003|261026135527099003|261026121527099003|261022115727099003|261022105027099003|261022075727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: C3Yn2ZokJwQJ1IR7M/aeIdFiOaXPMERfe4NSyDOJ426Tl3jI1pobCu0ziDtlxb9EIvym1IYtkF9IunQ2sITsJA/vuKCiHeN4YNrCX9p4ih20lyRt85cm3AUqUkij41r6yMyQzxTw7c+7NqNAiN+KYvV56y0ZBauGz2o3DXAaR0J0x9kLjF8f0ijvxgkOmznodSUwHgw+1eY7l+y0ENmmdCdvO95Lo6poq4G17/YD6M2sumCrNEAE3UHR2CyKcvoRrCPIbc2q7dmBK/Nueg706vtgMPkPy1/LDYFO0G74Dh+0RlDlPFGBVBCylU19aGvX+VOWVTm4ZZRPfNhTfqpSKyFuOFyvRjmErWAySwAr4iPElVoU/AUZoTwxvp/Ao7E3dkv2IoppOskKhKY8aiQRaWGTSrwC+FrR1lYcltPeL0QFbyI3ReXbCKT6RsDOx2zgawXOV9eoaenzkemZNoctMR1iv+3h8q5mS02fa4dNkksJ1mBqNFn63y/Mms9vRt05fKFDR4hTzrTp2bvsP9yCa6JvP3hWXw85LdG6zRbrnuWjOPyaf9mfKjAtblhab0abeQvyrOXDVLLeDFp8KexPBG02Wmsi6cBf6qYm/92SVeL5Vl2afzg/55QISWa4EfeSZIYv7U8sGq7PK0VzdIqvPmK+fCE0rkbl0h6Go/tC7G8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(19092799006)(23010399003)(366016)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261021133027099003)(261021121427099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021130227099003)(261021123027099003)(261026135527099003)(261026121527099003)(261022115727099003)(261022105027099003)(261022075727099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rIkw2Yb8wt6ZWgS0VKIA5baGbFBMrq8OSRcWZc/b1DAgGpb+vbIHU5i3poT5?=
 =?us-ascii?Q?/45vDTfS49vL0kS4HlEBtPeqELyXrGKqbPw028x9NCzujJnX3wn3M8IUO2vj?=
 =?us-ascii?Q?/bqWal3s5IhZRDF2fODYNNwfPoq+/q4aGbpzOkwVHFr9Z3Ey+cx+la2etaAO?=
 =?us-ascii?Q?kis5cicoXgQSbyzXXFrQ2ksPwRIuiLNPyfS0NBVpL/sft8dqIbGxPmUVKu8U?=
 =?us-ascii?Q?BFTG37yM5NcbRyP0k1tLrb7flegwvHPJEVt4xh4pdGXJUnu+h48oA8ts0NAw?=
 =?us-ascii?Q?GROaR3t+/OXzpuncBvTwiQal7T5rndluuLaVkyNxn+MdQjAi/amiQUV0Alov?=
 =?us-ascii?Q?LBYt/j00jvB2NtzLizy8eHSj/Pw+yxJl/O67Xso7zV35pZHqUIJV1jXsVj6/?=
 =?us-ascii?Q?FXZ++nSeyAb77vv49oxsksCPJXKjWR+oGCGtWbv9c3Xrnz4FMHQ7lFSiRWkp?=
 =?us-ascii?Q?HI6Y6l4XVp/d3Eu1ux3jY1zdRTxbZQE5nBaf/5LHeNXzuj473DprkCMdva/H?=
 =?us-ascii?Q?zR22pc7N6G6Sgm6Av3ph+zg7CRdvWHDbb9wZNKVTwEkwnCySgZie1mJHPpXq?=
 =?us-ascii?Q?73Wek+qrvK+YOA2oXqGLlvIh+8TNu4ZeWtfMU9d7yF5cOaXaKqtmfCnV0p0V?=
 =?us-ascii?Q?bLJyLCp04kukWZAP/351bmmSi3z63vjbRa+CkOHMXB0FGIltbx86BXjbJ1Ig?=
 =?us-ascii?Q?httChfPcWfrUYIoAHfjWaSfM4W2bHDIboKNCYFEos8dfhkI+BxPMSYjPMLQG?=
 =?us-ascii?Q?BN3Mj83OVzKwQYzJx16wYIeJMhCnlOI9TeGIKH65Zs6yt+1pCt83heMD/2MF?=
 =?us-ascii?Q?Tszw0p3NhoA1JkzBWiYOXeNBt4k8JDqP/ksKSUN2gHOvu4NgDYSaaKr+hyW/?=
 =?us-ascii?Q?2irUcxul5x8UK+X1eqBATZ4y280y/lZufIsttju4lTMgMRl2EX7e8f8wq8H4?=
 =?us-ascii?Q?5pTEP08irG6vq9ON23rErBCYayZxuQKzGDgS5mvy4nkGlEhpBw1v1Kfj+4SJ?=
 =?us-ascii?Q?6MCkaNGuG+Cdozf0hM7HHFB/lklndqTWIbfv4Aa7CtpqJvCekbBgcmLUH2Wc?=
 =?us-ascii?Q?+hq1v3WoR9vWXjDAp1umbUEsCVwqSjmyCP9VbnRFqPxOV5tDkmU6E0uFqRu5?=
 =?us-ascii?Q?U8llmjvDV/Opxuv7I30WEOux1M41MSJlxhWiKmlZ/QehgJGNRmZ6F2qsooE0?=
 =?us-ascii?Q?45efQw+w2ZlD+dTSoVJlTRvPGHQ3oYnxuJp2CIHQWeh1Qguce/93WHpkkiGL?=
 =?us-ascii?Q?xF3HiPMTjwrTGZD1NOrnHXeKZ0XZK/1bdrmXx5UKFcUbgLQHH/MBAX0tmg0R?=
 =?us-ascii?Q?KZdRItmtDV8gyGubK4YwK4qkJQxua37dkplExiUW05ZZpKqrFPkgspuMZEGr?=
 =?us-ascii?Q?WTgzRjlp5e0+G9id5kBBus0GFHDvX3/R+S7EkSPBkN50vvFpOrtpXaSyCtKg?=
 =?us-ascii?Q?CD5GsOWKY0Co9dCt+M8BPfbRAo8asXIkLgeAQ+J++gTRREOfW2kR/KT6kR+h?=
 =?us-ascii?Q?LiSQ3aUrPW8UOWhR4Pj+GfqsmQVK7ILtaGPiZiRRgRNaO2ZBZ2EiBl7GAPUJ?=
 =?us-ascii?Q?f8/6aFO0Towxe1iWmHG+YhKNaRodllcwxgijkh7ARQ5PJ5/tKJDVrOgPiN/N?=
 =?us-ascii?Q?2GrMl5HkAQ8orVJk6b9ak6tcWhC7vNqXjrBWSvBuQ0hxVlEifSlUMkYA0Rps?=
 =?us-ascii?Q?vxoG1cnC7JecZbHr0WKgyy2+QZF9bELriNc2sdNrB5lXMSeWiyfM9Bgv+gjj?=
 =?us-ascii?Q?h1WD3w6dc2fz0p+lfWPF5tSbTkI/sAk=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a53830f1-c988-4c36-a8dc-08df54cbd326
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB5130.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:37:31.3380 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xqVBzIB0D5Sb01a/ZkRBNiASo3P3bDSUbNkTN4K/+kZTtr6qaucPgmX93M6ca3LWlM2pgszzNkLsnl8oS3pZvFIrxw31vvFJZwr+fB8fxqE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9743
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

Extend the sandbox SCMI agent to emulate sensor discovery, readings
and configuration. Add sensor and thermal-zone DT fixtures and
enable SCMI thermal support in the sandbox configuration.

Add one functional test for sensor metadata, scalar readings and
enablement. When thermal support is enabled, also check the
DT-selected zone's temperature in millidegrees Celsius.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
Changes in v2:
 - Remove Assisted-by 

 arch/sandbox/dts/test.dts                  |  34 ++++
 arch/sandbox/include/asm/scmi_test.h       |  31 ++++
 configs/sandbox_defconfig                  |   1 +
 drivers/firmware/scmi/sandbox-scmi_agent.c | 186 ++++++++++++++++++++-
 test/dm/scmi.c                             |  67 +++++++-
 5 files changed, 317 insertions(+), 2 deletions(-)

diff --git a/arch/sandbox/dts/test.dts b/arch/sandbox/dts/test.dts
index 903e0f28e1f..1e089f14b39 100644
--- a/arch/sandbox/dts/test.dts
+++ b/arch/sandbox/dts/test.dts
@@ -854,6 +854,11 @@
 				linaro,sandbox-channel-id = <0x14>;
 			};
 
+			sensor_scmi: protocol@15 {
+				reg = <0x15>;
+				#thermal-sensor-cells = <1>;
+			};
+
 			reset_scmi: protocol@16 {
 				reg = <0x16>;
 				#reset-cells = <1>;
@@ -2252,6 +2257,35 @@
 		compatible = "sandbox,thermal";
 	};
 
+	/* Inert provider: leave the original sandbox thermal fixture untouched. */
+	scmi_test_foreign_thermal: scmi-test-foreign-thermal {
+		#thermal-sensor-cells = <1>;
+	};
+
+	thermal-zones {
+		scmi-test-high-bit {
+			polling-delay = <0>;
+			polling-delay-passive = <0>;
+			thermal-sensors = <&sensor_scmi 0x80000002>;
+		};
+
+		scmi-test-second {
+			polling-delay = <0>;
+			polling-delay-passive = <0>;
+			thermal-sensors = <&sensor_scmi 7>;
+		};
+
+		scmi-test-disabled {
+			/* A matching provider must not bind a disabled zone. */
+			status = "disabled";
+			thermal-sensors = <&sensor_scmi 0x80000002>;
+		};
+
+		scmi-test-foreign {
+			thermal-sensors = <&scmi_test_foreign_thermal 7>;
+		};
+	};
+
 	fwu-mdata {
 		compatible = "u-boot,fwu-mdata-gpt";
 		fwu-mdata-store = <&mmc0>;
diff --git a/arch/sandbox/include/asm/scmi_test.h b/arch/sandbox/include/asm/scmi_test.h
index c9717118bcb..7a4c19434e2 100644
--- a/arch/sandbox/include/asm/scmi_test.h
+++ b/arch/sandbox/include/asm/scmi_test.h
@@ -57,6 +57,25 @@ struct sandbox_scmi_voltd {
 	int voltage_uv;
 };
 
+/* Sensor wire attributes are kept raw to test the protocol bit layout. */
+struct sandbox_scmi_sensor {
+	u32 id;
+	u32 attr_low;
+	u32 attr_high;
+	char name[16];
+	s64 value;
+	u32 config;
+};
+
+#define SANDBOX_SCMI_SENSOR_COUNT 4
+
+enum sandbox_scmi_sensor_page {
+	SANDBOX_SCMI_SENSOR_PAGE_OK,
+	SANDBOX_SCMI_SENSOR_PAGE_ZERO,
+	SANDBOX_SCMI_SENSOR_PAGE_TRUNCATED,
+	SANDBOX_SCMI_SENSOR_PAGE_REMAINING,
+};
+
 /**
  * struct sandbox_scmi_agent - Simulated SCMI service seen by SCMI agent
  * @pwdom_version: Implemented power domain protocol version
@@ -78,6 +97,18 @@ struct sandbox_scmi_agent {
 	size_t reset_count;
 	struct sandbox_scmi_voltd *voltd;
 	size_t voltd_count;
+	/* Per-agent sensor fixtures and targeted faults. */
+	u32 sensor_version;
+	struct sandbox_scmi_sensor sensor[SANDBOX_SCMI_SENSOR_COUNT];
+	enum sandbox_scmi_sensor_page sensor_page;
+	u32 sensor_fault_command;
+	s32 sensor_status;
+	int sensor_transport_error;
+	bool sensor_short_reply;
+	u32 sensor_page_max_desc;
+	u32 sensor_config_get_calls;
+	u32 sensor_config_set_calls;
+	u32 sensor_config_wire;
 };
 
 /**
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index ce7115dda19..4257e4f4478 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -359,6 +359,7 @@ CONFIG_SYSINFO_SANDBOX=y
 CONFIG_SYSINFO_GPIO=y
 CONFIG_DM_THERMAL=y
 CONFIG_PMBUS_THERMAL=y
+CONFIG_SCMI_THERMAL=y
 CONFIG_TIMER_EARLY=y
 CONFIG_SANDBOX_TIMER=y
 CONFIG_USB=y
diff --git a/drivers/firmware/scmi/sandbox-scmi_agent.c b/drivers/firmware/scmi/sandbox-scmi_agent.c
index 08eaa4519e8..5372442425f 100644
--- a/drivers/firmware/scmi/sandbox-scmi_agent.c
+++ b/drivers/firmware/scmi/sandbox-scmi_agent.c
@@ -12,6 +12,7 @@
 #include <scmi_protocols.h>
 #include <asm/io.h>
 #include <asm/scmi_test.h>
+#include <asm/unaligned.h>
 #include <dm/device_compat.h>
 #include <linux/bitfield.h>
 #include <linux/kernel.h>
@@ -67,6 +68,9 @@ struct scmi_channel {
 static u8 protocols[] = {
 	CONFIG_IS_ENABLED(SCMI_POWER_DOMAIN, (SCMI_PROTOCOL_ID_POWER_DOMAIN,))
 	CONFIG_IS_ENABLED(CLK_SCMI, (SCMI_PROTOCOL_ID_CLOCK,))
+#if CONFIG_IS_ENABLED(SCMI_SENSOR)
+	SCMI_PROTOCOL_ID_SENSOR,
+#endif
 	CONFIG_IS_ENABLED(RESET_SCMI, (SCMI_PROTOCOL_ID_RESET_DOMAIN,))
 	CONFIG_IS_ENABLED(DM_REGULATOR_SCMI, (SCMI_PROTOCOL_ID_VOLTAGE_DOMAIN,))
 };
@@ -1161,6 +1165,168 @@ static int sandbox_scmi_voltd_level_get(struct udevice *dev,
 	return 0;
 }
 
+/* Sensor protocol. Use wire offsets, not host structure sizes/alignment. */
+#define SANDBOX_SCMI_SENSOR_PAYLOAD_SIZE 100
+
+static size_t sandbox_scmi_sensor_desc_size(struct sandbox_scmi_sensor *sensor,
+					    bool legacy)
+{
+	if (legacy || !(sensor->attr_low & BIT(8)))
+		return 28;
+
+	return sensor->attr_high & BIT(8) ? 32 : 52;
+}
+
+static int sandbox_scmi_sensor_reply(struct scmi_msg *msg, s32 status,
+				     size_t size)
+{
+	if (!msg->out_msg || msg->out_msg_sz < size)
+		return -EINVAL;
+	put_unaligned_le32(status, msg->out_msg);
+	msg->out_msg_sz = size;
+
+	return 0;
+}
+
+static int sandbox_scmi_sensor_process(struct udevice *dev, struct scmi_msg *msg)
+{
+	struct sandbox_scmi_agent *agent = dev_get_priv(dev);
+	struct sandbox_scmi_sensor *sensor = NULL;
+	u8 *out = msg->out_msg;
+	size_t size, offset;
+	u32 id = 0, count, i, index;
+	bool legacy = agent->sensor_version == 0x10000;
+
+	if (!out || msg->out_msg_sz < 4)
+		return -EINVAL;
+	if (msg->message_id == SCMI_SENSOR_DESCRIPTION_GET ||
+	    msg->message_id == SCMI_SENSOR_READING_GET ||
+	    msg->message_id == SCMI_SENSOR_CONFIG_GET ||
+	    msg->message_id == SCMI_SENSOR_CONFIG_SET) {
+		if (!msg->in_msg || msg->in_msg_sz < 4)
+			return -EINVAL;
+		id = get_unaligned_le32(msg->in_msg);
+	}
+	/* Count configuration attempts to check skipped and failed requests. */
+	if (msg->message_id == SCMI_SENSOR_CONFIG_GET)
+		agent->sensor_config_get_calls++;
+	else if (msg->message_id == SCMI_SENSOR_CONFIG_SET)
+		agent->sensor_config_set_calls++;
+	/* Model the original SMT transmit check for a 128-byte channel. */
+	if (msg->out_msg_sz > SANDBOX_SCMI_SENSOR_PAYLOAD_SIZE)
+		return -ETOOSMALL;
+	if (msg->message_id == agent->sensor_fault_command) {
+		if (agent->sensor_transport_error)
+			return agent->sensor_transport_error;
+		if (agent->sensor_status || agent->sensor_short_reply)
+			return sandbox_scmi_sensor_reply(msg, agent->sensor_status, 4);
+	}
+	for (i = 0; i < SANDBOX_SCMI_SENSOR_COUNT; i++) {
+		if (agent->sensor[i].id == id)
+			sensor = &agent->sensor[i];
+	}
+	switch (msg->message_id) {
+	case SCMI_PROTOCOL_VERSION:
+		if (msg->out_msg_sz < 8)
+			return -EINVAL;
+		put_unaligned_le32(agent->sensor_version, out + 4);
+		return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, 8);
+	case SCMI_PROTOCOL_ATTRIBUTES:
+		size = 20;
+		if (msg->out_msg_sz < size)
+			return -EINVAL;
+		memset(out, 0, size);
+		put_unaligned_le16(SANDBOX_SCMI_SENSOR_COUNT, out + 4);
+		return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, size);
+	case SCMI_SENSOR_DESCRIPTION_GET:
+		index = id;
+		if (index >= SANDBOX_SCMI_SENSOR_COUNT)
+			return sandbox_scmi_sensor_reply(msg, SCMI_INVALID_PARAMETERS, 4);
+		/* Firmware selects the page, independently of client capacity. */
+		size = 8;
+		count = 0;
+		for (i = index; i < SANDBOX_SCMI_SENSOR_COUNT &&
+		     count < agent->sensor_page_max_desc; i++) {
+			offset = sandbox_scmi_sensor_desc_size(&agent->sensor[i], legacy);
+			if (offset > SANDBOX_SCMI_SENSOR_PAYLOAD_SIZE - size)
+				break;
+			size += offset;
+			count++;
+		}
+		if (msg->out_msg_sz < size)
+			return -ETOOSMALL;
+		memset(out, 0, size);
+		if (agent->sensor_page == SANDBOX_SCMI_SENSOR_PAGE_ZERO) {
+			put_unaligned_le32((SANDBOX_SCMI_SENSOR_COUNT - index) << 16,
+					   out + 4);
+			return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, 8);
+		}
+		put_unaligned_le32(count |
+			((SANDBOX_SCMI_SENSOR_COUNT - index - count) << 16), out + 4);
+		offset = 8;
+		for (i = index; i < index + count; i++) {
+			sensor = &agent->sensor[i];
+			put_unaligned_le32(sensor->id, out + offset);
+			put_unaligned_le32(sensor->attr_low, out + offset + 4);
+			put_unaligned_le32(sensor->attr_high, out + offset + 8);
+			memcpy(out + offset + 12, sensor->name, 16);
+			offset += 28;
+			/* LOW[8] extended; HIGH[8] axes, HIGH[21:16] axis count. */
+			if (!legacy && (sensor->attr_low & BIT(8))) {
+				put_unaligned_le32(123, out + offset);
+				offset += 4;
+				if (!(sensor->attr_high & BIT(8))) {
+					put_unaligned_le32(456, out + offset);
+					put_unaligned_le64(-40000LL, out + offset + 4);
+					put_unaligned_le64(125000, out + offset + 12);
+					offset += 20;
+				}
+			}
+		}
+		if (agent->sensor_page == SANDBOX_SCMI_SENSOR_PAGE_TRUNCATED)
+			offset--;
+		if (agent->sensor_page == SANDBOX_SCMI_SENSOR_PAGE_REMAINING)
+			put_unaligned_le32(count | (7 << 16), out + 4);
+		return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, offset);
+	case SCMI_SENSOR_READING_GET:
+		if (msg->in_msg_sz != 8 || get_unaligned_le32(msg->in_msg + 4))
+			return sandbox_scmi_sensor_reply(msg, SCMI_INVALID_PARAMETERS, 4);
+		if (!sensor)
+			return sandbox_scmi_sensor_reply(msg, SCMI_NOT_FOUND, 4);
+		size = legacy ? 12 : 20;
+		if (msg->out_msg_sz < size)
+			return -EINVAL;
+		put_unaligned_le64(sensor->value, out + 4);
+		if (!legacy)
+			put_unaligned_le64(0x123456789abcdef0ULL, out + 12);
+		return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, size);
+	case SCMI_SENSOR_CONFIG_GET:
+	case SCMI_SENSOR_CONFIG_SET:
+		if (legacy)
+			return sandbox_scmi_sensor_reply(msg, SCMI_NOT_SUPPORTED, 4);
+		if (!sensor)
+			return sandbox_scmi_sensor_reply(msg, SCMI_NOT_FOUND, 4);
+		if (msg->message_id == SCMI_SENSOR_CONFIG_GET) {
+			if (msg->out_msg_sz < 8)
+				return -EINVAL;
+			put_unaligned_le32(sensor->config, out + 4);
+			return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, 8);
+		}
+		if (msg->in_msg_sz != 8)
+			return -EINVAL;
+		agent->sensor_config_wire = get_unaligned_le32(msg->in_msg + 4);
+		/* A zero interval requests no change to the effective interval. */
+		if (agent->sensor_config_wire & GENMASK(31, 11))
+			sensor->config = agent->sensor_config_wire;
+		else
+			sensor->config = (sensor->config & GENMASK(31, 11)) |
+					 (agent->sensor_config_wire & GENMASK(1, 0));
+		return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, 4);
+	default:
+		return sandbox_scmi_sensor_reply(msg, SCMI_NOT_SUPPORTED, 4);
+	}
+}
+
 /**
  * sandbox_scmi_of_get_channel - assigne a channel
  * @dev:	SCMI agent device
@@ -1356,9 +1522,12 @@ static int sandbox_scmi_test_process_msg(struct udevice *dev,
 			break;
 		}
 		break;
+	case SCMI_PROTOCOL_ID_SENSOR:
+		if (!CONFIG_IS_ENABLED(SCMI_SENSOR))
+			return sandbox_scmi_sensor_reply(msg, SCMI_NOT_SUPPORTED, 4);
+		return sandbox_scmi_sensor_process(dev, msg);
 	case SCMI_PROTOCOL_ID_SYSTEM:
 	case SCMI_PROTOCOL_ID_PERF:
-	case SCMI_PROTOCOL_ID_SENSOR:
 		return sandbox_proto_not_supported(msg);
 	default:
 		break;
@@ -1396,6 +1565,21 @@ static int sandbox_scmi_test_probe(struct udevice *dev)
 		.reset_count = ARRAY_SIZE(scmi_reset),
 		.voltd = scmi_voltd,
 		.voltd_count = ARRAY_SIZE(scmi_voltd),
+		.sensor_version = 0x30000,
+		.sensor_page_max_desc = 2,
+		.sensor = {
+			{ .id = 0x80000001, .attr_high = 5 | (29 << 11),
+			  .name = "voltage", .value = 3300 },
+			{ .id = 0xffffffff, .attr_low = BIT(8),
+			  .attr_high = 2 | BIT(8) | (3 << 16),
+			  .name = "axis-temperature" },
+			{ .id = 0x80000002, .attr_low = BIT(8),
+			  .attr_high = 2 | (28 << 11),
+			  .name = "temperature", .value = -123456,
+			  .config = BIT(1) | (9 << 16) },
+			{ .id = 7, .attr_high = 2, .name = "second-temp",
+			  .value = 99 },
+		},
 	};
 
 	debug_print_agent_state(dev, "probed");
diff --git a/test/dm/scmi.c b/test/dm/scmi.c
index 9e0b70a24b9..fa6276d8705 100644
--- a/test/dm/scmi.c
+++ b/test/dm/scmi.c
@@ -18,6 +18,8 @@
 #include <scmi_agent.h>
 #include <scmi_agent-uclass.h>
 #include <scmi_protocols.h>
+#include <scmi_sensor.h>
+#include <thermal.h>
 #include <stdio.h>
 #include <asm/scmi_test.h>
 #include <dm/device-internal.h>
@@ -223,10 +225,12 @@ static int dm_test_scmi_cmd(struct unit_test_state *uts)
 	 * This estimation is correct as far as a corresponding
 	 * protocol support is added to sandbox fake serer.
 	 */
-	if (CONFIG_IS_ENABLED(POWER_DOMAIN))
+	if (CONFIG_IS_ENABLED(SCMI_POWER_DOMAIN))
 		num_proto++;
 	if (CONFIG_IS_ENABLED(CLK_SCMI))
 		num_proto++;
+	if (CONFIG_IS_ENABLED(SCMI_SENSOR))
+		num_proto++;
 	if (CONFIG_IS_ENABLED(RESET_SCMI))
 		num_proto++;
 	if (CONFIG_IS_ENABLED(DM_REGULATOR_SCMI))
@@ -248,6 +252,8 @@ static int dm_test_scmi_cmd(struct unit_test_state *uts)
 		ut_assert_nextline("      Power domain management");
 	if (CONFIG_IS_ENABLED(CLK_SCMI))
 		ut_assert_nextline("      Clock management");
+	if (CONFIG_IS_ENABLED(SCMI_SENSOR))
+		ut_assert_nextline("      Sensor management");
 	if (CONFIG_IS_ENABLED(RESET_SCMI))
 		ut_assert_nextline("      Reset domain management");
 	if (CONFIG_IS_ENABLED(DM_REGULATOR_SCMI))
@@ -544,6 +550,65 @@ static int dm_test_scmi_clocks(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_scmi_clocks, UTF_SCAN_FDT);
 
+static int dm_test_scmi_sensor(struct unit_test_state *uts)
+{
+	struct sandbox_scmi_agent *agent;
+	struct scmi_sensor_info info;
+	struct udevice *agent_dev, *sensor, *dev;
+	s64 value;
+	u32 config;
+	u16 count;
+	int ret;
+
+	if (!CONFIG_IS_ENABLED(SCMI_SENSOR))
+		return -EAGAIN;
+
+	ret = load_sandbox_scmi_test_devices(uts, &agent, &dev);
+	if (ret)
+		return ret;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_SCMI_AGENT, "scmi",
+					      &agent_dev));
+	sensor = scmi_get_protocol(agent_dev, SCMI_PROTOCOL_ID_SENSOR);
+	ut_assertnonnull(sensor);
+	ut_assertok(device_probe(sensor));
+
+	/* Test sensor discovery and a scalar reading */
+	ut_assertok(scmi_sensor_get_count(sensor, &count));
+	ut_asserteq(SANDBOX_SCMI_SENSOR_COUNT, count);
+	ut_assertok(scmi_sensor_get_info(sensor, 2, &info));
+	ut_asserteq(agent->sensor[2].id, info.id);
+	ut_asserteq_str("temperature", info.name);
+	ut_asserteq(SCMI_SENSOR_TYPE_CELSIUS, info.type);
+	ut_assertok(scmi_sensor_read(sensor, &info, &value));
+	ut_assert(value == agent->sensor[2].value);
+
+	/* Test sensor enablement */
+	ut_assertok(scmi_sensor_config_get(sensor, info.id, &config));
+	ut_assert(!(agent->sensor[2].config & BIT(0)));
+	ut_assertok(scmi_sensor_enable(sensor, info.id));
+	ut_assert(agent->sensor[2].config & BIT(0));
+
+	if (CONFIG_IS_ENABLED(SCMI_THERMAL)) {
+		struct udevice *thermal;
+		int temp;
+
+		/* Test the DT-selected thermal zone and millidegree conversion */
+		ut_assertok(uclass_get_device_by_name(UCLASS_THERMAL,
+						      "scmi-test-high-bit", &thermal));
+		ut_assertok(thermal_get_temp(thermal, &temp));
+		ut_asserteq(-12345, temp);
+	}
+
+	/* Restore the original configuration for further tests */
+	ut_assertok(scmi_sensor_config_set(sensor, info.id, config));
+	ut_asserteq(config, agent->sensor[2].config);
+
+	return release_sandbox_scmi_test_devices(uts, dev);
+}
+
+DM_TEST(dm_test_scmi_sensor, UTF_SCAN_FDT);
+
 static int dm_test_scmi_resets(struct unit_test_state *uts)
 {
 	struct sandbox_scmi_agent *agent;
-- 
2.50.1

