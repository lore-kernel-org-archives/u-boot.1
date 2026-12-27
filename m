Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B139606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 09:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Au+inuKj;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=qy7RL+wI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 18F2C80AA0;
	Sun, 27 Dec 2026 09:07:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kYcegl60beLb; Sun, 27 Dec 2026 09:07:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 35CD3808D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798362452;
	b=UVhRsvvmjxOACEdQFLkOBbhEwoLoYNuBeeF5O2uV0zNldanPwfI1fyXYsR7OkyXifrTR
	 9Ez0pK00lMydfMJCJfTiN+w4xWCENd35qs65jhKr64J+i11Zv6x/4tGpSg8VDiF3hGkd3
	 moOzGm5cihq4XhINURhwnhW+Bwk5ZCH1AKUp1O8N//DeD/UfudJSyRHKPTbxYN11625vJ
	 NO80XNI9Kny59rx1LVBZnG9ir+P0HnlxmwPjexfRTke2AjvsMWNES2GxKG3XJxOVQb7Wa
	 dBQDT9Rbcb4cpaeKRKlhAWAxekqLOZYQuepllwazK1u/zSAi5rfK4VkF7GM8DKnneUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798362452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9pvUyLYsbIyld9i6JVkjsy1qcwdY4EvG3CHfM9EDWzU=;
	b=Ajb+2pknBE7nhEQN/lRjGkt7v5hTUDNvFdBeUCWjYmQ7aY5ifIrKO1IoJ5oRl8sez/Qu
	 V7PamoSE578C7z03x4SaFAv8DRXFMPItygQHblJYNBzCE1/lFCkuHqicxOiLyHFuz0mc4
	 o7mtOHb6YrPt3sxKhtH4r+WDgk37iOv7sG/Bg8v5G0O/KHmcpOSHgRAgT+R1FbO34Cjf7
	 KIXWlgtXLfJCRnHsrikllxDRacXFxF+M4tgtTOPVVGQuWiOlgQdUHJzNdNaCbe+OOpv89
	 On0L1Do+Pr/eufemZcPvq4o5egJIyJ+Ofa2NkDys6vLepzScVlLdhh755/nxvsBCX2Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798362452;
	bh=9pvUyLYsbIyld9i6JVkjsy1qcwdY4EvG3CHfM9EDWzU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Au+inuKjpikEaGT5zUso5X5s0EXlYkshGBikcaBfj0lBwvm7wAHmLPzITknIYMeec
	 JbmS+ikr0Z+/yKI2GbvZoJLl3S4J6mTJntrdHMIDes/BtRIeS9YvzS6NyHx7oKxAN+
	 dxMMIbG9SowKUhNjVr4MkNk9yi2OH7CZLKS1BCtxVKfESq8yAnFaCvAYNOHlEFqcqm
	 6fX1+xWK8QM3+V1Ffo6yHIRsGfgpMYWh1AOV7JZWDJ1sCyH1jHPQt3lj8Aj2KJPw6F
	 QiSXZT+IFlyEuFlpOzMCKRDGWczZwcEPhtfd1z+/UpJ4Md4vD4OHMGLwVyTAXah2ds
	 2fm5elxphYMPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 35CD3808D3;
	Sun, 27 Dec 2026 09:07:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 54CB443
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 09:07:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 45EE6605F1
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 09:07:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kOmDVR2oFA8F for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 09:07:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2B51E605EE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c105::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c105::7;
 helo=ch4pr04cu002.outbound.protection.outlook.com;
 envelope-from=tanmay.kathpalia@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=qy7RL+wI
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c105::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2B51E605EE
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 09:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9pvUyLYsbIyld9i6JVkjsy1qcwdY4EvG3CHfM9EDWzU=;
 b=qy7RL+wIVIyCGr17nEaW8ja1ul9o/ZBzEXhLGXKqL3p8RNmmFc2kpVEYdOI+QxQiATtgLjEVlUsacGYDu27fGWdPDF54blXp/mCjQJhqsTkg/1UDiCVTCMhW4sA8MNFB5lomlM70NTWIhgigrpqt7W8KvniBOKZdKTgMYmz1DpYPj5Z4Pt5jcVfDcvjGeAx8EW2GO2BzfSSzb0aMPwPRp8/sLvFIbpos/8dpurOarAvWB4rcHfFYbOjuP2t/sh0++7LmLVpeHdIXyf6AKGeDlMPOG8ujllfHbxirm7dhxd6CKwkPYEIBybjFHxdPWKoycga0EDT6CHLO53Jb9YXGtA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DM4PR03MB6208.namprd03.prod.outlook.com (2603:10b6:5:39c::19)
 by LV0PR03MB854854.namprd03.prod.outlook.com (2603:10b6:408:601::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 27 Dec
 2026 09:07:23 +0000
Received: from DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04]) by DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04%6]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 09:07:23 +0000
Message-ID: <cbd0ce99-1d1e-4ae8-8d20-6c195e92f65c@altera.com>
Date: Sun, 27 Dec 2026 14:37:13 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mmc: spacemit: configure tx clock
To: E Shattow <e@freeshell.de>, Yixun Lan <dlan@kernel.org>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org, Anand Moon <linux.amoon@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>,
 Dave Klotz <DaveWK225@protonmail.com>
References: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
 <20261213-05-spacemit-sdhci-misc-fix-v1-1-2b5a5cf58389@kernel.org>
 <11f57a27-7527-4136-85ac-c03434352c77@altera.com>
 <20261225114958-GKB15197@kernel.org>
 <663cb658-a1e5-4796-9f53-ac4e0f578d03@freeshell.de>
Content-Language: en-US
From: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
In-Reply-To: <663cb658-a1e5-4796-9f53-ac4e0f578d03@freeshell.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN4PR01CA0119.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:275::14) To DM4PR03MB6208.namprd03.prod.outlook.com
 (2603:10b6:5:39c::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR03MB6208:EE_|LV0PR03MB854854:EE_
X-MS-Office365-Filtering-Correlation-Id: d9d97577-2941-4ce4-e869-08df63f8d18f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|261223233116899003|7416014|1800799024|10067099003|261028144727099003|6133799003|261022075727099003|261021123027099003|261009223027099003|261022113327099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261102123227099003|4143699003|56012099006|5023799004|11063799006|22082099003|55112099003|18002099003;
X-Microsoft-Antispam-Message-Info: 62HCoGvF8V3BOuEtPRaEfVdyWso0FBe9imX4Y2QGQ0hOdZyl2zDdqoUV9jQOfRC1nN8ruBVnR/62ohLOu26oyQcb05DZLuDeQb08tdXdy1YZSJilQ+93tABlJ0Jeco1XQ5g67gcDztAXO7GIyUVgsqrZzldwtzezZ8ASK8tc15aLyxh2YYhG2N7FACmFAS5onYnR5lNFoY4gbb3/xpq0HaLWdnxp9KkN2UdTdEiH4AtV35/F4FEvuni7U9o1DFcljCdHTAYvtltyAuQXZq0eqASjSLuy6Au0tMU3cOyD5hO+I1YKOACECeQe5wBSGow3Vrueo8P1TfNx6Z1U8IS4lhyz0krkemrpSkTJ2max3JdcgxEaDmxuShwwi8GeX/8z3rBnkEiLFdYACypLV/gNW10vbK0lQyDgNnxAMvIlEJfEjTReNf4hshJqLZ+TUCv8B89c9eegpW50BT/04haBk/xQb5A2PW4xqNmRCoadgWb2qzx3FpMIQ2U7jv5GYmJDb8rvWeb788VWUtInl4YUSR05L1T1KHppqZvjH1JZVqdHwHzFVUoG1NPBKUONngjKT3yYQULAoTmY2FLDRfpX0HIOj5B5ICHX7ojt5vKhD+4pI9DE/xpblNHQaVFU00kj9h8n07sv1SbX7tIDlWfGUkHt+nPmgIkmgmrluzqBV2I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR03MB6208.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(261223233116899003)(7416014)(1800799024)(10067099003)(261028144727099003)(6133799003)(261022075727099003)(261021123027099003)(261009223027099003)(261022113327099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261102123227099003)(4143699003)(56012099006)(5023799004)(11063799006)(22082099003)(55112099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ny8xZnpWeDdmUEZ1bWp1cFJtdGN4NlphclN0SE9pb1Vud0ZNK0MzM1ZvZlkr?=
 =?utf-8?B?Q1k0ZFhuRUJhR2JTZUgrT0Z1MTlBaHR4a0pLVUZrdlFNNi94YU96aDBhK0J6?=
 =?utf-8?B?Mjc2amFiV3JqbDg3UXNEcWxxSmFEbTl1SVNra01GcXNTcEhpRGljUG0wOXdI?=
 =?utf-8?B?MUxXN21pdEowNXc1UjlXQi9Wckk3VUxIUi9NYndxdENVc0dKU1JCOU5mU1JB?=
 =?utf-8?B?ZmlWTlgyZDR6eEpRNTBXVUIvMGROd3ZieUg3VWZCOHJPN05xYytreE5WcFE0?=
 =?utf-8?B?WkVPWUU2TjFyVWpPRThMb2E0bGhkMXVEcUc0Q0VjVnA3NDdTL21NNzRqL0lT?=
 =?utf-8?B?dTZOQ0JtT0xSaWRsOXVwN1R3UXFXQUw0QkM5NmxPUERMNkVUN1UvTU9wTjZF?=
 =?utf-8?B?WXhvNVh3Y0pjYjAycEZic0FwYldGWGtKNi9zL0VmNzJBNi9nNDZvOHV3R2Ur?=
 =?utf-8?B?UEtBYnlkNjNQTTI5ZStDdXk2WS82ZzRFdFI5YmtsdmViamNzWTY4T0ZSakhN?=
 =?utf-8?B?ZTI0Rk5sV3RCeUloeXBUd3RoV0VZOHlHREdVbFI1VnRxeFdoS213b2tEOW1I?=
 =?utf-8?B?UVZYbWZTTEhaNjdwbXhGb2hxOGJycDAwNUZUWUREd3o0YWVGejJjaHBXM3hz?=
 =?utf-8?B?cGpPdS9NN3VObWtRVEl5eW56VTdFY1EvWlp0VTZiWXFHVzhwbnNPbEZFejAv?=
 =?utf-8?B?S3ptTTh1RHhPZmJYVFRyZ0RabHpBaU5LOEVVNzRhMldoQVNOamU5N3BwV3Vz?=
 =?utf-8?B?K000RGhBN2FnWVlrR2V0aFBQZjBYaGZUWXhTOU9ERHJDTFptV2pwYlZQV1gy?=
 =?utf-8?B?K3VGeUdobVBUS2IxR0ZoeGJtclFhaTd2Vkk4cDhxQTM5Wkh0TXZUL0J5MVdX?=
 =?utf-8?B?eXNvQWM1Ly9lWFdOdEdUR29wTU1ZZjJNT0pMTFkyTGtvczB1RDRKcXNpb1Rr?=
 =?utf-8?B?UzIzM0Q3SXpYaSs0TnZ4YkdTZkkyditnS3lTSEdSWXE5V2E4ZHNycE1oMDg0?=
 =?utf-8?B?MlhWTHZENk1LbFRTSFE4empFVFFVdDRhQ1hkaGNZNFkrVlE2Rnp2bmd4ZXlu?=
 =?utf-8?B?aWJJR2lmQXV3ZW4yd0lHeVQyT1RmdVgzQ2dMSUlJL1Y0dFY3VVp1Z0tHMVlu?=
 =?utf-8?B?OHNoUDBFcEZ4b1d4by8wbzRQNnZRLzYyZ05nQXR5L2VIT1RhUHkvbm1RSzds?=
 =?utf-8?B?NHdVaDRzYTlFcmwyMWdubU95eHlZK1k1aUt5Nm54cmxHWGZxOG1rQ2FXSE5s?=
 =?utf-8?B?R0ZpK3RySlZQRDY5RnZmc0l1VHFQQ2xvNktTTENFU3BoOXV1bVJWSndEek4x?=
 =?utf-8?B?MXFYZGhaTllTNHFQREFYQm1MaFpUQXJGY0VVOFlndWVKZUJ0T0t1TkV4dHJx?=
 =?utf-8?B?M0RuRnVUNElmRGRUNnZFYmxzMk9ydU40ZGQ2bWk4YUNTV2FFekFzUjNPMEs0?=
 =?utf-8?B?ZWdiM2RoUGJOeFFRMnFCcVRBUjE2cEsyaUIxMmZ0dlFmRlVTOXByOWNaNENX?=
 =?utf-8?B?czdsdTk4c3VqZ21MRkVCcDRLWW5MbG4vU0RNcEF4blhkTldxbDFjUTB6VzZO?=
 =?utf-8?B?Nk5tV0p4YWFHcmNVQ20rbmppVkp1cThiVmtEU0lkdXk3TGw3N3ArbmY2UFFQ?=
 =?utf-8?B?SVVnVnpkeWNVUEtFYk5HWENKVDA3R3B4WXRjZ3NlcnBLdTQvaEJLV3pRZnZ4?=
 =?utf-8?B?T1RocjM4dWN5QWFMeVcxUkpWWDNReEJCblc4NXFPd0lZRkRKMFI3N0FyZW5v?=
 =?utf-8?B?Q3JjcnFVSWdQQ25UQWk4aW1IYjQ2a2llNkZ1cExuZmJrQ2ZoN3hYTHlEYVo1?=
 =?utf-8?B?eTFiRDU3MFo3MFBrNjNrRGJUUW1oVnEyUW5pdzdpM2xrNHpxazBoaWl4U0tB?=
 =?utf-8?B?TFFFZ2UyVG1vYVNNaU9sdHY1N3RvY0kxWmhacWRDSU1EandUU3d3M3NPZUhH?=
 =?utf-8?B?UDFSOXRMTWEzQW9scjdjSHEwWnBTVEovbXNLQ1RxejVXTWlzSmsrSDQ1ZGdU?=
 =?utf-8?B?SngwWFBiUmxQM3ZRbjlYK3hxUk1FUGxObDZ1cnFsV25ieWVvRnVLazlKQ2xT?=
 =?utf-8?B?ejFURzlnVXNpUURXNnpOSjZicEIrcHFCdFpnT2RHNkhtbi9yQ1laaU9JdHBm?=
 =?utf-8?B?ZkNKa1N6RW1lUlhVdm9jWDl0WXB4Sy9YcmxuMm5CNXRZR3hJMnJPS2xPbVFJ?=
 =?utf-8?B?TzFjcEZ4L0xTN2lYZ1FYRjh4V1hCRjRHY0xOdFdvSUxQZ2phRVZXZzhkMDl2?=
 =?utf-8?B?YmIySDhnN3lsQWxvb1JRWEVBSTY2U1JCVnY5UWROMEVNZGExcE54YWx3QWNT?=
 =?utf-8?B?VTBkSERpVE8wREt5S3RabTJSbVlESklTV0JWZU5Gb01vOUtib1EyZFBJYjdO?=
 =?utf-8?Q?P435ZwJGCa9RhBPE=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9d97577-2941-4ce4-e869-08df63f8d18f
X-MS-Exchange-CrossTenant-AuthSource: DM4PR03MB6208.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 09:07:23.3414 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f1Mq8zyOrAF3o8gSzV1iz2SzEWmGMPzSwAYX5as/eS4R1OEmxqhqGQXOsxuQijMXAT5Ptd+6kZ7+btOuqqdMPcj7LCkUc7ObiS1cQNVCKkQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB854854
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun, E,

On 25-12-2026 21:34, E Shattow wrote:
> Hi Yixun,
>
> On 12/25/26 03:49, Yixun Lan wrote:
>> Hi Kathpalia,
>>
>>    Sorry, I missed your email while sending out v2, I will
>> address it in v3

No issue, it happens. Thanks for addressing in v3.

>>
>> On 01:10 Tue 22 Dec     , Kathpalia, Tanmay wrote:
>>> On 13-12-2026 12:21, Yixun Lan wrote:
>>>> The two MMC modes - MMC_HS_52 and MMC_DDR_52, which also need to
>>>> configure TX config register.
>>>>
>>>> Signed-off-by: Yixun Lan <dlan@kernel.org>
>>>>
>>>> ---
>>>> I wasn't able to test on real MMC device due to limited availability
>>>> of hardware. But in theory, it matches the controller's capability,
>>>> it also align with kernel side code.
>>> This doesn't actually match the Linux kernel driver for MMC_DDR_52.
>>>
>> Indeed, there is a mismatch
>>
>>> In Linux (include/linux/mmc/host.h), MMC_TIMING_UHS_SDR50 is 5 while
>>> MMC_TIMING_UHS_DDR50 is 7 and MMC_TIMING_MMC_DDR52 is 8, so:
>>>       if (mmc->ios.timing <= MMC_TIMING_UHS_SDR50)
>>> evaluates to false for MMC_TIMING_MMC_DDR52 and clears
>>> SDHC_TX_INT_CLK_SEL (same as UHS_DDR50).
>>>
>>> In U-Boot (include/mmc.h), enum bus_mode is ordered differently:
>>> MMC_DDR_52 (4) comes before UHS_SDR50 (7), while UHS_DDR50 (8) comes
>>> after it. Using `mmc->selected_mode <= UHS_SDR50` therefore sets
>>> SDHC_TX_INT_CLK_SEL for MMC_DDR_52 while clearing it for UHS_DDR50,
>>> which diverges from both Linux's sdhci-of-k1.c and the K1 TRM (where
>>> TX_INT_CLK_SEL is for default-speed / SDR HS hold time).
>>>
>> got confirmed from SoC vendor, for MMC_DDR_52, it also need to set bit30 -
>> the SDHC_TX_INT_CLK_SEL, so logic here of this patch in U-Boot is correct,
>> while the kernel side needs a fix

Thanks for checking with the vendor. Please mention the vendor confirmation
in the commit message, since the TRM doesn't state this and the kernel 
driver
currently differs.

Did the vendor also say anything about UHS_DDR50? It uses the same UHS mode
select value as MMC_DDR_52 in sdhci_set_uhs_timing(), but the bit is still
cleared for it. If that is intended, that's fine.

>>
>>>> ---
>>>>    drivers/mmc/spacemit_sdhci.c | 14 +++++---------
>>>>    1 file changed, 5 insertions(+), 9 deletions(-)
>>>>
>>>> diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
>>>> index fdedb9a301a..089f7c1919d 100644
>>>> --- a/drivers/mmc/spacemit_sdhci.c
>>>> +++ b/drivers/mmc/spacemit_sdhci.c
>>>> @@ -336,19 +336,15 @@ static void spacemit_sdhci_set_control_reg(struct sdhci_host *host)
>>>>
>>>>      /*
>>>>       * Set TX_INT_CLK_SEL to guarantee hold time at default speed,
>>>> -    * HS, SDR12/SDR25/SDR50 modes. See SDHC_TX_CFG_REG (0x11c).
>>>> +    * From MMC_LEGACY to SDR50 modes. See SDHC_TX_CFG_REG (0x11c).
>>>>       */
>>>>      reg = sdhci_readl(host, SPACEMIT_SDHC_TX_CFG_REG);
>>>> -   if (mmc->selected_mode == MMC_LEGACY ||
>>>> -       mmc->selected_mode == MMC_HS ||
>>>> -       mmc->selected_mode == SD_HS ||
>>>> -       mmc->selected_mode == UHS_SDR12 ||
>>>> -       mmc->selected_mode == UHS_SDR25 ||
>>>> -       mmc->selected_mode == UHS_SDR50) {
>>>> +
>>>> +   if (mmc->selected_mode <= UHS_SDR50)
>>> Since `enum bus_mode` is not ordered by speed type, please avoid
>>> comparisons on `mmc->selected_mode` and instead add `MMC_HS_52`
>>> explicitly.
>>>
>> so patch of current version is actually working fine, but if you prefer an
>> explicit expression, I could think of writing a switch, something like
>> 		switch (mmc->selected_mode) {
>> 		case MMC_LEGACY:
>> 		case MMC_HS:
>> 		case SD_HS:
>> 		case MMC_HS_52:
>> 		case MMC_DDR_52:
>> 		case UHS_SDR12:
>> 		case UHS_SDR25:
>> 		case UHS_SDR50:
>> 			/* set bit 30 */
>> 			break;
>> 		default:
>> 			/* clear bit 30 */
>> 			break;
>> 		}
>>
>> or a more simple GNU C extension form
>>
>>                  switch (mmc->selected_mode) {
>>                  case MMC_LEGACY ... UHS_SDR50:
>>                          /* set bit 30 */
>>                          break;
>>                  default:
>>                          /* clear bit 30 */
>>                          break;
>>                  }
>>
>> What do you think?
>>
> All of less-than or greater-than or ranged expressions are without any
> meaning for 'enum' type as an R-value.
>
> I think the form of switch statement is clearer to understand.

Agreed. I prefer the first form, with each mode listed explicitly.
Also update the comments above.

Thanks,
Tanmay

