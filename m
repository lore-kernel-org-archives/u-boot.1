Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E524B606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 09:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nwf57i7z;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=claRvYWh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AFDBA80F32;
	Tue,  1 Dec 2026 09:29:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xr2vQXekgJ3f; Tue,  1 Dec 2026 09:28:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 84A2280F34
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796117339;
	b=SFx2r+NTTuJPAN2fPjlnyI6ozZ1hCtvnaOunrme1gOXwpLcX/fJYLtXeV3buNYZaoKB9
	 Z5sbnX9W1FZjjLrVYajN0N48upeJYzvWUatol+eXEExVBGlZ3Y65IR64HuFp3H6kmZDle
	 h2fFnN3M1PtEnxelhcPSOC4GtcGo7DfdxwUKX5Mad6tuhgOQMnRzO9cFGtEWkdXLYHSlg
	 N3BmklCamRzdKhxGS1YfS7X9PDKIpB/8sm8pqR3DFIxofJEvOMPEF5AfBby+K2DSJCKUD
	 NS19TEaE7CYIoZMNwGREZD+U+aaclmBMyK4rNjiSQ4uwO3pLQHlKB3RKOwJPWhvDyUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796117339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=RbXCZs38rwLRft4yDUTjGvCpxjcxgQUQg4FfiM+PPaI=;
	b=HKmRpwX04ho/s54cobyqQ2XavA/J7vWfbTE1zar4vFYJYftZVYGh7U3dDKcbbmadbO5z
	 TxUCrQLew4fh5ofdf5s3+PKTvTQAE2/wJxk3cTxTuMf9kvX8Xaig8GJeoRkWmojnMiDJG
	 zE1OCSWbcbqYA0yOL2JjltDNX4WatPeQql5VcX4KBHUaWrWldxiM5SkPjr1nzBH90X7jx
	 6U1kBOoBd1tPlqFFMQ1nsfbTfFPqi6eToBNXhyBgR47uoEDWScwWpbS4bLYvb36zJUgqi
	 eEV3aCTYwY95o4YCvcL22jP+a6T/wkQsPVJKM2+4oPEXpKO7j+YteYviyVDx5ilIjtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796117339;
	bh=RbXCZs38rwLRft4yDUTjGvCpxjcxgQUQg4FfiM+PPaI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nwf57i7zEdtIHMiIKpTR1voUHWF4lEtZq/pOjIIV5tC1ZqHj6Gzwa5twO5J4bBHUS
	 Jhb6Hccmml6oynke1b4XwwZFRkysXMhf2GoIT/y4u0kdqrkAmu/3EGB8Cuix6DATbG
	 P1qPQ4rgBi5bNDqZGKpyArH89GEc4/V3jX3jWj6EaOY1JpMmVu/MzWWesDBioXr52A
	 s+gV7Lzbscljj+gIn68d/AwQjsVanWHriBAS+7JCSPTQEYZ9V8Bf9GeDGogW+PV9uh
	 DkOiTBZZxSesGzLgtDA1uR6XCgMcDqvlQ2575CsTvmhM7CKp7qKPfHBpaEfIVxQ/V8
	 tu/7pBLOaKX+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84A2280F34;
	Tue,  1 Dec 2026 09:28:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E41B3C0
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F41B360E1C
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bFVxZhvGtnZ4 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 09:28:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39C3E605CC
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
 header.s=selector1-NXP1-onmicrosoft-com header.b=claRvYWh
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 39C3E605CC
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RbXCZs38rwLRft4yDUTjGvCpxjcxgQUQg4FfiM+PPaI=;
 b=claRvYWh+EuRjIB4MLVfxKRQW8giAZ2VdDKJTgS9ZrpW9Chn3wPrQM70mKfFtYjow1fKWmIXj1JRrkcf03okpJHxqMUaszckZbVBEvgGwxT3YERvIMiZZfaLqaHqExU72wvfjFYgf4lApqs7KRvbPxuMZHz07v4Z70SZlVjazbPc9UguDlLbL3pTDFrw1+W4Nx7ji7Mi9Xc7FC4IJnYGf71QCRC51lEYboPT57IKTJ3wEzQ/mgPallZr8BghY4AIPmmSD4cpS3H4wiBAMYjLL/dBW8n71a9j2vxmiXIjW5GfMAM05tlkL2KVQxi6dFtScTtBTg+uXMFZ8c99PWwYnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by GVXPR04MB10327.eurprd04.prod.outlook.com (2603:10a6:150:1e2::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:28:50 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 09:28:50 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 4/4] board: nxp: imx9{5,43}evk: Enable SCMI thermal
Date: Tue,  1 Dec 2026 17:33:37 +0800
Message-Id: <20261201093337.2218928-4-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201093337.2218928-1-ye.li@oss.nxp.com>
References: <20261201093337.2218928-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0015.apcprd04.prod.outlook.com
 (2603:1096:4:197::21) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|GVXPR04MB10327:EE_
X-MS-Office365-Filtering-Correlation-Id: 00af1c80-3ade-4b88-66eb-08df4f8d8204
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|1800799024|376014|366016|22082099003|18002099003|56012099006|11063799006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: uQhi0Rd627UF89lwSWl5tf/wx3Q0BbxRlna1GPnv/GxA/xZt3A8kslK9kPy0k8bYMWDAY1moGrlatC95lkwr5zegjDGkucVdxNi0RyKsv3B5J528G8XVl1WbEs4ty24dUfY2ZrRdHH2zrE1Go7nUJzVVGDTqOvJ/BzpJUxX33NnCNGjxdTXODzvzWB08fHaWSAaeDoAELTikWQOq3v0+0ElgMCozOkl6zWG+SGuTEmL/mZi1NhzO7jZj7b7N66BS7vzsv+7NjWXalFJp3yTnCKrBErkjGS0hDTy07n49YoONznGtMBZjeLv27PGibnm2O9fzqArRrz47MjBooChUTag0axLFadMNBWj34taXQHYFK0pLi1IFrvA8HjEAyWeNPVVa3m+D8nxPDeOte3TFYQ5EMcjX7y3yGeLmqsmQ7dGm6TqBhkYxhTFDV4yToMEsWhW8EdI74B2wmm/iGMWfSQmS3yJTyrsXs6ifMf7y04eeIQY3JkdOeW4KR69BXgQcIvzwaMYS+EgC43ax/G1AVNhDgZaLmQuTImSnUGF8iPeC/dtcJY2g/BOVmXwXtrm9iH5GfzmacnFSCDI8XuG4d3ivF91r/uwFMb49tqnBtqBVA5s+7MTv8xqe9zl90k10adMWvQfnN+Gq434a6HUHC6IjDTozy5ARFQ2frYCvHnI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM0PR04MB5121.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(1800799024)(376014)(366016)(22082099003)(18002099003)(56012099006)(11063799006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0yMU1ZSdNjMj48gvcLPiXUdgNS9zCwn79uYEr5TzMglOieCBFh1QPsKMlXvp?=
 =?us-ascii?Q?DKTbUQmgeSj9/T4Vk326MH5y9onlVk3xXqWP2oQPdfOWeNuYOymucWp8Ny3o?=
 =?us-ascii?Q?EQxpqTw7xK7teseg+faUEC/KNyKVg7UjrRaqy6YRiVSzb8mp59ZXhleZbmgH?=
 =?us-ascii?Q?WIO/VAL5p0NQy9IWVs0LHMN/NYA1uElLLOWi64QL064t9dE6OToTLYMbhY6F?=
 =?us-ascii?Q?HfWkNqukpJZELsAKSvIFjdXNF63pif9xbVEHJoxubcE42e0m9lNCjsauCYsg?=
 =?us-ascii?Q?cWO5dISZIXunlFK3GlJdXNrKXlDlYIVY7Pxdzo3aGsOPUUCsph1u99FfmZfG?=
 =?us-ascii?Q?IrUcOEdq8kYLTNsxBQsrD/5Jek7y5H08+V6W4JPThcGnJaKMu/wsF83z0aw9?=
 =?us-ascii?Q?NjFQoGME8cm4SK+GpFQhWtJC44+WJ5u5WwkIoK4gENRtwcYn0CbBpAxVQ48U?=
 =?us-ascii?Q?6kvvNi+8RGxdy6DIh3lfLvYt3iWbWnLMH06wtDOAMljjfICDAy6pjkHPwfq9?=
 =?us-ascii?Q?3npmAtUpWXV3XXWzf+G1WrVX63ws+3DR6Eb+ibR6HHeIPfXGvR87dDOla0ED?=
 =?us-ascii?Q?yEsyOCd6Cr1cdu7DyC7Qp1TlS/xp7rB8+fy8ZB6xeEkTV8lNbXrsCy5Qi/BS?=
 =?us-ascii?Q?k/1rajKrmTR1f+sYVG90lUf4MVL4VdKnjkKaeQNd+ExGBxeWZgiBtnDbldrY?=
 =?us-ascii?Q?LBHw2GBeQ6POpUrZJ0/QG9yxZdk4m7JsXVeiKEPIvd/dL4PAin0en4Ny/mRd?=
 =?us-ascii?Q?dn5D0RVSsTWiAePRp/frAG7O/iN9ut0EtIfKkGZFLsi/VYHv2lSNMLYexQZI?=
 =?us-ascii?Q?nVfkEvMtk2izfZSR2gVLCXHkpgS268Rus1vi+kvgVW3NYfpejGJOfclxHyAB?=
 =?us-ascii?Q?hNtOv01bi7NPMhknQGMKLKjXeHbhxHkr60+9Fk4ai3qyUXYArcTh5e2Q60sz?=
 =?us-ascii?Q?MIuDTFaznAImVG2SyEMfrFqAuwT1ed7UPq0CynOrgDH1byX+PuGJpreOAXoQ?=
 =?us-ascii?Q?Zf++iGuXYdcQZ5IwtSsuGduxTzlFD8dnuZYJqadMGm/C9hSkoWNOSO5AzuwB?=
 =?us-ascii?Q?xqVsnSOSPZl7Yal4q7vgIweagtcL/s2p1k6rHMR4uS6OCMNjF04N7np5zN3A?=
 =?us-ascii?Q?/mYbb3Txl8GwgPvPGMaTAttiXGp+B9QLDdVRWAyiuGMGRGHUnWesIjG2g/aa?=
 =?us-ascii?Q?RWENBm3PHB1e4yK/LJYk1p+uG/QaSgRs/iwvbQPoWQUUxNfdzwBo2iUKneqa?=
 =?us-ascii?Q?/yWYjXy+5Q+M5oxgnRfx5pb8p4PEUaVUPC5Dkd6LZdVFcYOPFY8w5IJEr67X?=
 =?us-ascii?Q?VqP7HNz/LvtNKBQfuotYNo6yOsHeY5fPrXpV7Wvj1QaSkZ/jS107MRp5Z731?=
 =?us-ascii?Q?Uju2ksAB139/UsFr5RL1fAzfZDM4mxyOT1FH82uzzTdpdDNrFjpDYdgTE46Y?=
 =?us-ascii?Q?SQG/Ch1juCeQHhLzDX4Xjr1PcZxzs1LNYTa6Db0aqTaXS7b1gFx9XRNTkgAG?=
 =?us-ascii?Q?5Kp7TYfPPBX05rTN/oxed0HITFNUDKyKWrX7kMlQA+L6vyMrFJnu6BZrmQhs?=
 =?us-ascii?Q?T1wWNiwQYDW0najc8td7JlP3iU1sq2CSq2Az2sm2FoF4XMUOfMPY27qbpwBu?=
 =?us-ascii?Q?dg3dEFamgo6Juy9Tqu3dfXxupVaIEEFFqnBt0EzKCq8bs+0eyS+SToeok61F?=
 =?us-ascii?Q?ZzeqVh+IUsimT0XryDFhZXhUwbSUFIwNUpo9foWrHiUU7GFWwcOI27ctTlo8?=
 =?us-ascii?Q?KqXbl7cLfSbx3+zeBios+ulUN4mW1bM=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00af1c80-3ade-4b88-66eb-08df4f8d8204
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:28:50.3364 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NTHcBpgKYIbQzgCBgYQdfXGQhkhDSp52mQwvKP0ZLbF7bxth0KkxtTZa+Qi9H4ULgx+f66MDMuWYtV/Uy7tjMpQGCJjK1IsHSFp5xrwX84c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10327
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

Enable SCMI thermal and sensor drivers in u-boot, and enable temperature
command to list and get temperature from thermal device.

For iMX943 EVK, remove unused CONFIG_SPL_THERMAL as well.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
 configs/imx943_evk_defconfig | 4 +++-
 configs/imx95_evk.config     | 3 +++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/configs/imx943_evk_defconfig b/configs/imx943_evk_defconfig
index d0d1c0d98b1..7e383011342 100644
--- a/configs/imx943_evk_defconfig
+++ b/configs/imx943_evk_defconfig
@@ -50,7 +50,6 @@ CONFIG_SPL_SYS_MMCSD_RAW_MODE=y
 CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_SECTOR=0x1040
 CONFIG_SPL_DM_MAILBOX=y
 CONFIG_SPL_POWER_DOMAIN=y
-CONFIG_SPL_THERMAL=y
 CONFIG_SPL_WATCHDOG=y
 CONFIG_SYS_PROMPT="u-boot=> "
 CONFIG_CMD_ERASEENV=y
@@ -65,6 +64,7 @@ CONFIG_CMD_GPT=y
 CONFIG_CMD_MMC=y
 CONFIG_CMD_PCI=y
 CONFIG_CMD_POWEROFF=y
+CONFIG_CMD_TEMPERATURE=y
 CONFIG_CMD_USB=y
 CONFIG_CMD_SNTP=y
 CONFIG_CMD_CACHE=y
@@ -134,6 +134,8 @@ CONFIG_FSL_LPUART=y
 CONFIG_SPI=y
 CONFIG_DM_SPI=y
 CONFIG_NXP_XSPI=y
+CONFIG_DM_THERMAL=y
+CONFIG_SCMI_THERMAL=y
 CONFIG_USB=y
 CONFIG_SPL_DM_USB_GADGET=y
 CONFIG_USB_XHCI_HCD=y
diff --git a/configs/imx95_evk.config b/configs/imx95_evk.config
index 4c2aa2271c1..4b1da0e7435 100644
--- a/configs/imx95_evk.config
+++ b/configs/imx95_evk.config
@@ -69,6 +69,7 @@ CONFIG_CMD_MMC=y
 CONFIG_CMD_PCI=y
 CONFIG_CMD_POWEROFF=y
 CONFIG_CMD_REMOTEPROC=y
+CONFIG_CMD_TEMPERATURE=y
 CONFIG_CMD_SNTP=y
 CONFIG_CMD_CACHE=y
 CONFIG_CMD_EFIDEBUG=y
@@ -149,6 +150,8 @@ CONFIG_FSL_LPUART=y
 CONFIG_SPI=y
 CONFIG_DM_SPI=y
 CONFIG_NXP_FSPI=y
+CONFIG_DM_THERMAL=y
+CONFIG_SCMI_THERMAL=y
 CONFIG_ULP_WATCHDOG=y
 CONFIG_LZO=y
 CONFIG_BZIP2=y
-- 
2.50.1

