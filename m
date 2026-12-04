Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE85606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 10:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hSmipvZc;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=lc7PqJow;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=lc7PqJow
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 555BB85868;
	Fri,  4 Dec 2026 10:13:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LPE2o7Et7fCr; Fri,  4 Dec 2026 10:13:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 633CF85CD7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796379222;
	b=qgcUhbrJvIDHrlszYTlKDMkoMm/spuCjwx35NvE6v9L1icTVO8zrNmNR2zXPaD1CwLI5
	 T7ab6O7VOTiHS45VWbov9hqXdMLn5OZx8Mhoq5kSndLmMp84u/hUsEiX0OtQKqCwoVMjC
	 zD4beMV09Z6cKE56NXMcapmnyjzcy/3XN4K0B40r7a5VYxsY0IA/L5xbe0w86JlvqP8v+
	 Jg6xMVTagHxbxWFQ2OLIDZ2kd6+23oXcPCD4apkwS7AiCtRv+cMq6I0QRF58nN/Wh3xV6
	 1llQNhkCcd72h/seirsJobuUjSmPjF0/AZJN+gyFdc/ONSW498gzfBoKQCvYNG41pPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796379222;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+bnMUfeJNvBNnyrPlXb4mHXsi/3tVfakkoXTA98/Idc=;
	b=cYPlZnF23E21dZPq7vbNA7hCPnkob6w26q/bPQwoufXsQnkG5R9JFP0aTzVqwWhgX33w
	 CIoHg3LA1vRb0AyBRCsxyxNOV8xulbEUtJQawh+pSAnSBY61Liovoqs28WP1I/W0QwUjY
	 QeAjpe72JnFcl0/IafJ718V+fYMb6hnCfmv9fbKj/93RL4hEjoHBAaK0DhZ+FW0tXrpLQ
	 LYgKS/jOk6TraON9mbbq8/jf6waTdRALBWgNfwqrWHyEjFzLw2wIuMtTNnjP9T6ynV+VW
	 xgRNnj/xxB/ZhjaArP/0rUI7PVn6qC4FgCwqaVrfW9xyVXa5kH/uyaWcXDkpTrFL5mQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796379222;
	bh=+bnMUfeJNvBNnyrPlXb4mHXsi/3tVfakkoXTA98/Idc=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hSmipvZclGPds0YwZTaCWPlCWyCbhnJhnObuPq+qyWNDDS9ZuOwp/PYlXB7XZTpuW
	 TX+2TVm86xWV30882GYIK68eWN9jYjyJDdKaD7pkrHnyZR38s9GCSAR4xf0jdJeygj
	 HT24J7F1SCMKKjYdMJGF67XAlxmGcWF1ttJLyLd+ZPAcenHWT2P39/gyM9X34wRKoU
	 WRBlZof89uDYKzyoAISabWkEl/+BqKNNKhUEx/IaQQJ/wj94/QM8qWPssuFGi05/Wb
	 u+WMqVhuvWALJQMncQZHPlFTOmTZXdWJf891AawbwJBU8UNigatKad4czcDAnXO57v
	 LEONscsfM6vpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 633CF85CD7;
	Fri,  4 Dec 2026 10:13:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 523842FF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:13:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4458160D76
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:13:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jsWdt8pJgfDj for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 10:13:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0407D608B1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=lc7PqJow; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=lc7PqJow
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0407D608B1
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+bnMUfeJNvBNnyrPlXb4mHXsi/3tVfakkoXTA98/Idc=;
 b=lc7PqJow2wS9HkWGY+ZShmhFJ/B1RhDw0vXPJIRysqhtYFOMmDbGNFAeXIrw7tZpFEYTdiEnVlsJioqDyZ8IYPTOD4JKcRAZU6nzrApccdGr9w7iRl1lT7EbF8nLN9OhR1pw/WVqCf8BDjB5wJMUUxQJ+vR4LZ6Rg1cdnZPlnqY=
Received: from MA4P292CA0001.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250:2d::20)
 by AMBPR08MB11620.eurprd08.prod.outlook.com (2603:10a6:20b:738::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:13:33 +0000
Received: from MAD0EPF000008B1.eurprd04.prod.outlook.com
 (2603:10a6:250:2d:cafe::77) by MA4P292CA0001.outlook.office365.com
 (2603:10a6:250:2d::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:13:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008B1.mail.protection.outlook.com (10.167.241.133) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Fri, 4 Dec 2026 10:13:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+bnMUfeJNvBNnyrPlXb4mHXsi/3tVfakkoXTA98/Idc=;
 b=lc7PqJow2wS9HkWGY+ZShmhFJ/B1RhDw0vXPJIRysqhtYFOMmDbGNFAeXIrw7tZpFEYTdiEnVlsJioqDyZ8IYPTOD4JKcRAZU6nzrApccdGr9w7iRl1lT7EbF8nLN9OhR1pw/WVqCf8BDjB5wJMUUxQJ+vR4LZ6Rg1cdnZPlnqY=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by PAXPR08MB6653.eurprd08.prod.outlook.com
 (2603:10a6:102:15f::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:13:00 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 10:12:59 +0000
Message-ID: <32fe0625-8374-4abc-9d8c-9a15f82f0b70@arm.com>
Date: Fri, 4 Dec 2026 11:12:58 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH v2] net: ldpaa_eth: track the open state in the driver
To: Vincent Jardin <vjardin@free.fr>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>,
 Alexander Sverdlin <alexander.sverdlin@siemens.com>,
 Maxime Leroy <maxime@leroys.fr>,
 Florin Laurentiu Chiculita <florinlaurentiu.chiculita@nxp.com>,
 Priyanka Jain <priyanka.jain@nxp.com>, nd@arm.com
References: <20261127214450.865924-1-vjardin@free.fr>
Content-Language: en-US
In-Reply-To: <20261127214450.865924-1-vjardin@free.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM8P191CA0024.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:21a::29) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|PAXPR08MB6653:EE_|MAD0EPF000008B1:EE_|AMBPR08MB11620:EE_
X-MS-Office365-Filtering-Correlation-Id: 862a3e73-3561-48f5-800e-08df51ef4044
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021123027099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info-Original: SfmaI5FPJBtboA1/lONydQQO+lmFUFUbcek9wJMBUnRnaGaa+/75fzh2/PQte5YAffcFP54ErKD2P8gp15MsFbX4U1FOSD16+hofn0SF3uisxxsVgNm5udcEzsGVdhcexKSe9TJOUgqCmCUgYeK0FHRE6WyMFUTRouKSK+J0+Cph+ftoZITX/kle/zgE6309wdHoqNQj4/8C4O89jAER9GhNPand4YehgEtNXqNvJbwm+xNz+/sT8+61PjvlOrL+xekeoBInwtAsqV4xABmWuP1UHcrfhHAS3JcyfN3T9QXO+OnofJit9rk25jhB3yi3ZoUAVGqqVC4QCjaJiO0A9+/jyYQHbImaRLk0bSS97C3N4r2xdXRkhWbaXpSG7FO5HS9OIIuEZaDLpNGTLQW+jy6YaIaKC7xb+Tw2BMkL1HKfmCXmtHeZMGfcN8SaYMdNyMgdNEJ4JoeJ/TxJp9WkIQ/w0kVfLRE5LPF37DWD4IXoAvU3q288ddq0i5gEMvSypVgR7ffxUZ0jcs5y6vHFvOuJizZudRPldKJqUlm53erp83sSAVdX8T977jAn7M4bQQ628fCQ6sKVKl42bpaIZBZDiDpi1myowsm1DEF5ABdE/wNOmtFtzkLLGOtePeWwwi9YtRr08b7CPVMZEkBwqLoUWaVeKn1XAY+O/ZfqSBhfcbSHPdzWxz3QABfahmoNu5rBS98fUdLHSJKCMOAM2A==
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:AM0PR08MB11733.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(15866825006)(41080700001);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: TDvf+YQULizBowJMqSNjQyeBT8TPE0wyN8fInIWDFprMX4na8CkI0EoAYb1YkvNaB7/omUnoyFI1GCGfMkifRuL4OvHDym1YEszd25Li5Wz1c4sNnbZwcUX/AdWILvz0R3IguXthpf1Vq7VMHpEvB4Vq0vuSRaJrdxZSkKmcUlDwilTKPOjoVJffKGxidOe4DUSjp94n09idiXlyt1VLvAwdbxYqZ2ejuzb2mvsJKgWw8e64MvjsbuhZNhCKVrFurI0BHWWd4A9S5SjXLvx68XejpnWIvpKmsx+qbhcSgp2hDxYATmxOaRqqxVJLN99ov9npfZB+eWACPum09FU03A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6653
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MAD0EPF000008B1.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 0ba045e1-d572-443c-cd31-08df51ef2c2d
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|14060799003|82310400026|35042699022|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info: N/DEnlK2rfJa+v3W+PzafjaNmBfKRpRkFfcSIwo6uKferVinFpbjqKe4qMV17JpMvGBh4x//HFN8Dj1FbCpZtB7+Xnv5uuJmEMsJjz1HGqzZDzvUH7z+NCnYr/+pzUPzYoERMpcI2PeR+M4CxeylUs5KIWICBR6luG7ew/gybdzPbNVENgFULUk6RUVHVqc98NQQ2R/0Vo29bZKDQfCDSXIHztoFhlQD+6TCoN1jnbQ38LR4WUZw8IfXx4YcQz9lg+vhR8sbnvDqLdtMuLDbV2G6OTpmUlGlTy79VEY3UR1fhg63pRadI3Xg+DNOPglOoGGYN25Oj0s63XBX6N6Yzyd49nK+bRMQxlnvmvop5ijGYIkYASJwTHNbPx3W4AySs/jtZ44Jx4/qJDDma4KrVO3il0t3tzqkVrbDWRWXOuTeuWFo79TPtTk6S9nJAznnh92WGKydSI43guMc7ClPY64mTesmDZcmM9pbZeJXF3G6v1JHIpGoZee9mrZbScGx1ktsuPCLfHZuj54mgk1eUfBkB/8lj+SuywGT3ATubwRnRicQQlbSIYQtItJjqoH5gLYQm4OcyUQwtV7Vb3sH/cQiZckIaZs3lrV+dvzkjHafq1gPQGupQqXtJpbf7G0SM/0oj3br+mYpFtFxb+F6i7ZveK3qX2xE5sdhEZ/uo3HequIM4dSiKPN7lajDZ0D5zqSd6DGB1NkZER2Z+TlLIqkhbdSoewE1H1+pPMOnTTOWLrp/EWnPRw7+SMqwx1zr
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(14060799003)(82310400026)(35042699022)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(15866825006)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wVhTWq2vJmnVFiyBeCODgpdQPkCc5k7jD/7bbM+4IoILt8ri/lHkAXzS2dpe6v4Ys7CulPywHa5y4j/aRYGNzhNTXO8y73Xjyg1xeCB3w9si4A8OYnCzV+VZZyxglXJwb1l55UYU/cQkGnJBgEPCrllVqJpNzogyQX3Wy1yBI3iFaGcURUM5kRl9RGCESNIgC5EzcNZnsfaeOp+eY+BoI7PGdenPwQ8ARvzYx5UhqZBI5UKJWnQcA9eCjGECI8qqhewTNlo+VOkPyqIjBArC1WLnIuqetC3oR4y3eZH37IQXwqKekR7mBTrwc+vk9jCIGepeExamXt8qaYZZv6LN2gFW+PWRWjda1LGECZQeZEl8YDQAuu/PXTif5rQHbgxn81O+PKkraTW00g67PaBYwiyExW3AgE2HR6XOJTwd0HCKebOrC+7ChUiuzmvHRA8k
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:13:32.5507 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 862a3e73-3561-48f5-800e-08df51ef4044
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008B1.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR08MB11620
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Maxime Leroy <maxime@leroys.fr>
>
> ldpaa_eth_open() and ldpaa_eth_stop() use eth_is_active() to check
> if the port is open.
> But eth_is_active() tells whether the port is in use, not whether it
> is open!
>
> Fixes: 267c5146d3f1 ("drivers: net: ldpaa: add DTS based probing support")
> Signed-off-by: Maxime Leroy <maxime@leroys.fr>
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
> Reviewed-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>
> ---
> It has been tested on an LX2160A board (Nodebox v3) on its RGMII port
> (DPMAC 17), at the U-Boot prompt: 3 rounds of a tftp of a missing file
> with the errors:
>   "TFTP error: 'File not found' (1)"
> then a tftp of an existing file, each load transferring the file.
> Two loads in a row and a ping.
>
> Changes in v2:
> - Fixes tag: 267c5146d3f1, which added the eth_is_active() guards
>   (Alexander Sverdlin)
> - Add blank line after the early return of ldpaa_eth_stop()
>   (Alexander Sverdlin)
>
>  drivers/net/ldpaa_eth/ldpaa_eth.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)

Applied to u-boot-net branch for-main [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-main

[1/1] net: ldpaa_eth: track the open state in the driver
      commit: 862d59f2e0bdd4bc9b46a8e89ac7cfc61bd6146c

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
