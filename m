Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278A3606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kMCQDkHM;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=pgbPA93I
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED37260664;
	Sat, 19 Dec 2026 14:33:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SNOql-R94eTs; Sat, 19 Dec 2026 14:33:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D78F36066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797690793;
	b=Nq7dROs3Rl7yJscRNKfCgVn0GUfS0D5j9JQC8pl3vv6ZOHRKn5NY4p7vvrQRcR+s/NKs
	 jflVshG5HbnrK9odiCd1v7VG82pf+sYzfAzh0Q/lVfUPeLAGeeAYLYYgdJAILqUxVtFYl
	 kgfy3HgOoT/xf8g1m6d7p0iU0oUSC6NYWhS+HzvjrnCgHuXbwd8TNGuQZrc3PqSiMwhmR
	 BbDuBmTOZyFZGoHJkZZx23cskYc1Nw+gTp+ss/TNs69de8ijEvXSK5YfbqAFzc0Pio5XA
	 2xYBMartmuEZel+5B7HtAo7Ep32xzPVrGUe+gE2+oJxqnRqAxBYfK8u8QqrmmeqpEQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797690793;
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
	bh=R3GDXVuy8RclUFedbT6KEeiKWs/ieckucEKE0qa6SbI=;
	b=m8lP8W7gJ52Po4drrRXeZd+3/NWWUwUSIZ38zYaPp+W5nu/7RD2CM+STRDzwkoxZz82C
	 Y+DbB8F1nsolkEDmxvagaA3i4PB5v1TUfJvIgA0Obde1uS4CsuygY0NMML6TRpBafPsF+
	 +kSr5/eG+2oBQGSuUigdMTEwClG0YOfxi4u61/aPKuZ/rA1zbKhLWXHGs5Au+7gLMW1HY
	 nv2B44TaQVKHfCHHGRCXoj/pDcNiyZCYO4qF/wTyYdptyxmEGh2WMYwOYbtwUZfdbKkY0
	 YElcLAwgpZRosHf5ICIXbZX0JfdjoxfXk0ZTKs/YnS8PJMj4PDoRlkrry941zQRRuEQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=pgbPA93I;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797690793;
	bh=R3GDXVuy8RclUFedbT6KEeiKWs/ieckucEKE0qa6SbI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kMCQDkHMcrhjqK2bv8LJBPYs5cNcbqd3sylA/k7XbECBh2HLuPkxLZ26aVu2q+TPq
	 VANuiHz7KmnTc+Vxy7giQ0ZJ92ltYL4QBEeeQ2alyhIQoNp6TAXjIIHcmV1lKrL0ng
	 unw1gJOJOlbl/U16aPtpNdX0GJ/fSnX56FOs+/iNn7IDZ2D+En5gfUp55fCJfSPWtK
	 9d7awGPSrFwkEgR5rNEpD/sfvsoyCsSpL7hL2UZKTD/Ob4hFvhWc34yq7LqxWysrr1
	 37JLSBD+PCe0NQJrkEYKAf14NadkL2vhr92ESFTvFvi2nmGJOhNk6TKdFrY3kK3Ky5
	 d+o1WrW86n7ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D78F36066C;
	Sat, 19 Dec 2026 14:33:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CC114364
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:33:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BDE7C6066A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:33:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KSqqnEii-5Vj for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 14:33:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F6506066C
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c112::16"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c112::16;
 helo=cy7pr03cu001.outbound.protection.outlook.com;
 envelope-from=tanmay.kathpalia@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=pgbPA93I
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazlp170100016.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c112::16])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1F6506066C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R3GDXVuy8RclUFedbT6KEeiKWs/ieckucEKE0qa6SbI=;
 b=pgbPA93IV8/84ga6ser1116mSsprbxZHJ7pXxOQxQZT6mA/bPFgiCJmz5E7jL9NGOM/6o8D4vHVeTzzkWulf0uYj3eOVgH0uYdJ/YvnMZDV8EDmBcf+hbrNjhBkhx1dMSloYOBEMMpeGIoI60/lpOUBULSNssWbKRDn4Acoss/qZ5nNA+yuPVYFHhpT2hGxX6mVm+Bj3izf2+RHjqQ+7s7rXb+d+On1Zs5/hBQlitHrSsif9lgj2VmZTyAMl6KzFe5hFSxiVZPMkc/cDz/DTibZhEuClbMUDYt6k+mTe4WF5wFTJyfKdHlFPzoV4T3h0PArhbc82Sn+8wAOD+eWjEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DM4PR03MB6208.namprd03.prod.outlook.com (2603:10b6:5:39c::19)
 by SA1PR03MB989268.namprd03.prod.outlook.com (2603:10b6:806:4f2::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 14:33:05 +0000
Received: from DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04]) by DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04%3]) with mapi id 15.21.0731.005; Sat, 19 Dec 2026
 14:33:04 +0000
Message-ID: <6fcae627-6255-4ab9-be06-a4180c67df0e@altera.com>
Date: Sat, 19 Dec 2026 20:02:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mmc: core: disable UHS for forced non-UHS speed modes
To: Zixian Zeng <sycamoremoon376@gmail.com>,
 Aswath Govindraju <a-govindraju@ti.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Tom Rini <trini@konsulko.com>
References: <20261219-mmc-uhs-user-speed-v2-1-a199c0d27298@gmail.com>
Content-Language: en-US
From: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
In-Reply-To: <20261219-mmc-uhs-user-speed-v2-1-a199c0d27298@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN4P287CA0104.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:276::7) To DM4PR03MB6208.namprd03.prod.outlook.com
 (2603:10b6:5:39c::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR03MB6208:EE_|SA1PR03MB989268:EE_
X-MS-Office365-Filtering-Correlation-Id: 59401b61-df64-4940-544d-08df5ddcfde5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|5023799004|11063799006|6133799003|55112099003|18002099003|22082099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|261022075727099003|261022113327099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: THweAcZHWR04eYuKraIay/4A8HTGUjQ/KZkXqvJqk9+8Nm1p4d3BN06I+mI1wAcPAc1Jbu2doljKI0kDExzQv/Yt25xKhQfi+NDjAdHuLwNTAL83HzQGBgbJuYmzdilOqn641Eg/KKERqsII4p2ADSLPRBOP8tNi61l1ddrEzXF47LKzR4sLjL5fOJE/eDjG38CdtDmLOSnjo46iVF/c42vT8wQUPtvMby319GWSdVDREwFCrGDbCOYlC046PD4SHxD3wbsaqH5CbA3l2wUBuq580UoaXMmxCrt3hYgtEq89OD4Sg8t/H+E+IRk7rz9KzskPwDF9qkyL0Cz98QAJZ6rWH39hxDtemahfp0AMjDnftpuuwdgwGIRRRRdnH79kpJzJhDXAEZTUVjW0FTPGJFPUJARcWjcXKnzg7RQHM5d6hHm+G6DVQ3YJcqUrRnvxDk/YMnifUKrGpVneJzgEBsSWeY7DXgoPzk7VN38URfTwykxIfv9I1YYywv/E6+uaJG3ODiQOKYhpgyCwTAbX772uDN8zuG07haU2Q10w05lKbQTIcKSo5b4B3/BEE1am/JNjfGSDk6gP9x/HFmbT7eTR0EJAfij9B9EViiYjR0M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR03MB6208.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(5023799004)(11063799006)(6133799003)(55112099003)(18002099003)(22082099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(261022075727099003)(261022113327099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SklFVExseDNwMHR1d3pvYzlrQ0tPSHorYzMyek1UdC9adlRHTHhuMnErM1RE?=
 =?utf-8?B?UDVqUTBjZ0o4aHNFeXU1S3VQVFo1MUt6Tm5vSGk0YW9OZml3Z09uRkRVOER2?=
 =?utf-8?B?aWErc0Y2dHBLUkdlSmtaY01ZN1BjQU1TamhkSWQzZHFndFlZdFp2eW1GdUlx?=
 =?utf-8?B?aFhaQVN3UjU1YzlnWXlTZ0V6ajVaemtMZ0lUbnByc1NIdlNLWWhta0tUcUhL?=
 =?utf-8?B?RGlRM0N2T2Z3UVRGSm43YU52eGg0WmJ5SmdPTDZ3c3JNUTVSaGkyRDE5S2Fo?=
 =?utf-8?B?ZDZ3WDJ3UlZKRlBUZm1tRkhOc1VyejJid0thVUJZNld4ZDdtWStVQk4rVGxF?=
 =?utf-8?B?Z3pwUmpDRDd3aHBHMkcvT011VGkzOUUva0EweE9xdkNTSUtDYks4VXk3VkRL?=
 =?utf-8?B?TnQwUHE3RHUzNXI1bkRhalZ6Y3NvdjZJRmNEalV2QTJPODMwL3BqYnZrcVBw?=
 =?utf-8?B?d1ZGNFdJVDNzdVErR2JDMmgzdDNZSXV2bnZUbTR5ZkkrUXArb1MrOEYveWRL?=
 =?utf-8?B?c0VXOFFOTFhlbmxUZXFWODUzdzFCZ0s1V096YUJtRHg0c3FneUt3UG05NllT?=
 =?utf-8?B?eVMzdUpyV2w5Zmk1VU9YZkNHQmZnbGpWaVlKRTJyTkc1Z0U0b3ZzQVJ3VlRt?=
 =?utf-8?B?dDN2bTlxZVpYQ2YycDJrdEFZYUFRMnZjenpGb1BKSkVxcGFGSWRzaDViaE94?=
 =?utf-8?B?WGdoSmRGWEVESVp1RnkycGRVL3VoMU9xN1c4N1RUS1NYU1BTKzI3N0lKQTNU?=
 =?utf-8?B?eDVWdG9lL0VnY0Z5YkpVWVU4dm5HVUxQRTNHQkVGRHI3S1lSMm9SeVNFWFdt?=
 =?utf-8?B?RmhXbkFMNldYMnJpSEFmUzNwaFNDWXpXcnAraWcxK3FOQWJiODFpaVFUd2h2?=
 =?utf-8?B?SjBGQS9TVnJwcjZwM0d6OXhKVUQ4ZEpGUFZMZnlNS1lLcjYvMjBOb0JTaUxF?=
 =?utf-8?B?YjJiTHg1UzJ1OStkb1NJVEwwSHNqelY1YUc1Slg4RUhwWk9HMDk3cUhNRlBm?=
 =?utf-8?B?ck0xaTR0cjF2RGsweXVVeHFzTEtLUXZyNGhFeiswQ3V5MnJ1dmhESlZMWlVo?=
 =?utf-8?B?LzNGR3dQckU4dzJIYTFFNkJyUFp6VW5VVHRrV25uVUttL3JuM1FIdkZaTXho?=
 =?utf-8?B?dGQxM3czZDhyS3c3SzVxT2lNcVJWZE1KSHlnU3RVdnd1WE8yVW1KK2FuZWRu?=
 =?utf-8?B?WW9FSnpGYlRvMU80cy9DTnQ2VDRlTkxrdEpmazB4dHo2QUxqR051S3hnbW5m?=
 =?utf-8?B?ckdnSWRCZURHZVpzVzVXWjgwOTFxYWMvcFBkTGxZdlJjbjhOYWdGV2pSbk5E?=
 =?utf-8?B?YitQeEZFdzh5MkNPMXdwYkJsSWNHSSt4YjRoT0crekphdUp1S0ZvcXJCYkFu?=
 =?utf-8?B?V08ydXZSMU1oMnYyWStSWG04bUV0QTRSMXdYNjYzM3VjVmRrREZVWnp6dTJO?=
 =?utf-8?B?Nng5Q1JkN1NkNEY2eGJIZmJBWGVmRFFjSHRxQTQrdDR2OUdWYkFpV2U2eEg0?=
 =?utf-8?B?OG1FVDhQQTBZM0pSQTd2RVRZRk1jeWI0WVpqdGowNFRpMVVaOEVxcVl2TFhr?=
 =?utf-8?B?MldCN1UwME5TQXFYT0RiREZFZEIyT29FeTVRTURJL3Q1UjNIaENEVnZQQTZy?=
 =?utf-8?B?T1N1NjlaRDB3OXhUUGdVYlNNaW8vTXNFSjZNUHlUcnlHU2xtaGxhM0ZLUk5y?=
 =?utf-8?B?VVowcWExOEY0MlV1Rk5oUEpjczNGODBlbkJXNHk3ODNqZDI0TWZXMkx2WXRi?=
 =?utf-8?B?WktXWlZjbUg5aUpsb2FGWFlJUXd2cXhYdTVaTldxdWNacm9qcjZqemt6ZWp4?=
 =?utf-8?B?d2hMMlpQK2lJQWFFSldkQ3ZvdXlhS093QVZSUGh3ZGozemtpL3RQN3FuemdI?=
 =?utf-8?B?dkZHZVRka29SOTNOOUd3R25BVzJ5WFlaZ1lmYk13MWJaY0dralRwY3hFVnVZ?=
 =?utf-8?B?OS83Rk5wOW1EUmo0cmFnWDBGaVdlSVNCZDhHNWVqdjArRXNKcVhvOG05YzNT?=
 =?utf-8?B?QVNHOU91dUJ6bGErQVU4RmVzbk1uQ0pyeS9xbHNIRmlqYXZiY01xSU5BL3Fz?=
 =?utf-8?B?WjBBZTFyanhSdGhkZDFsY2thRHdhSjJOeVB1S05aOERDVXhlZTV2NFZSM0s4?=
 =?utf-8?B?eFZoOEZiSk1zdDNyc2JGZldPV1RPU3lKWmV4OWZOVWJTTVBFeWJOUFduSlNM?=
 =?utf-8?B?Y2ZLTy9nTGNmSnJOQ0NVSGw2NnlrSmR4MlIxRys1VXpqSWVHRUdHeDhlWDVQ?=
 =?utf-8?B?cU5IUDQrSy9iVEhmSmJtN0xIczdGTFdHMzZWRG9na3hNLzRZSHJZSWEwaEpk?=
 =?utf-8?B?QjlrdEgxMitPVFpLeml2dHBvY20zTFFqaTA2cnNNYnRLQlBUQlhvWmhzbnlo?=
 =?utf-8?Q?zcB17nKtp02xy2AI=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59401b61-df64-4940-544d-08df5ddcfde5
X-MS-Exchange-CrossTenant-AuthSource: DM4PR03MB6208.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 14:33:04.5463 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EWNztpn9TsZF+IZTuP/0d1cWdWy0kIqbvJPu+LU4CS7GND1TWURZLQ7Eq9QvaQJWwVgEUvFv0HFpcil3aisVnBZkTOgIbsOI7np+1s84e4I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB989268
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

Hi Zixian,

Thanks for incorporating the changes in v2, moving the host_caps setup
into mmc_get_op_cond().

On 19-12-2026 06:54, Zixian Zeng wrote:
> UHS negotiation must follow the modes allowed for the current
> initialization rather than the controller's static capabilities.
>
> When CONFIG_MMC_SPEED_MODE_SET is enabled, mmc_start_init() filters
> mmc->host_caps to the user-selected speed mode. However,
> mmc_get_op_cond() still checks mmc->cfg->host_caps when deciding whether
> to enable UHS, so it may issue CMD11 and switch the card and host to 1.8V
> even when the user selected a non-UHS mode.
>
> Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
> Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
> ---
> This patch fixes UHS initialization when a non-UHS speed mode is forced
> through CONFIG_MMC_SPEED_MODE_SET.
>
> When a non-UHS mode is selected, mmc_start_init() filters
> mmc->host_caps accordingly, but mmc_get_op_cond() still uses
> mmc->cfg->host_caps to decide whether to request 1.8V signaling. As a
> result, CMD11 can be issued and the card switched to 1.8V even though
> the requested mode expects 3.3V signaling.
>
> This issue was observed while debugging UHS mode selection on a Banana
> Pi F3 (K1) board: forcing SD HS still triggered 1.8V signaling, which
> made the mode selection fail. The fix disables UHS negotiation only when
> user_speed_mode explicitly selects a non-UHS mode, preserving the
> existing behavior for boards that call mmc_get_op_cond() directly
> without mmc_start_init().
>
> Changes in v2:
> - Move host_caps initialization and user_speed_mode filtering into
>    mmc_get_op_cond() and use supports_uhs(mmc->host_caps),
>    suggested by Tannmay.

Could you add:
Suggested-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>

> - Link to v1: https://patch.msgid.link/20261217-mmc-uhs-user-speed-v1-1-7733999ddc9f@gmail.com
> ---
>   drivers/mmc/mmc.c | 54 +++++++++++++++++++++++++++++-------------------------
>   1 file changed, 29 insertions(+), 25 deletions(-)
>
> diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
> index f9110c365fb..2fb477b31b1 100644
> --- a/drivers/mmc/mmc.c
> +++ b/drivers/mmc/mmc.c
> @@ -2970,12 +2970,40 @@ static int mmc_power_cycle(struct mmc *mmc)
>   
>   int mmc_get_op_cond(struct mmc *mmc, bool quiet)
>   {
> -	bool uhs_en = supports_uhs(mmc->cfg->host_caps);
> +	bool uhs_en;
>   	int err;
>   
>   	if (mmc->has_init)
>   		return 0;
>   
> +	/*
> +	 * all hosts are capable of 1 bit bus-width and able to use the legacy
> +	 * timings.
> +	 */
> +	mmc->host_caps = mmc->cfg->host_caps | MMC_CAP(MMC_LEGACY) |
> +			 MMC_MODE_1BIT;
> +
> +	if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET)) {
> +		if (mmc->user_speed_mode != MMC_MODES_END) {
> +			int i;
> +
> +			/* set host caps */
> +			if (mmc->host_caps & MMC_CAP(mmc->user_speed_mode)) {
> +				/* Remove all existing speed capabilities */
> +				for (i = MMC_LEGACY; i < MMC_MODES_END; i++)
> +					mmc->host_caps &= ~MMC_CAP(i);
> +				mmc->host_caps |= (MMC_CAP(mmc->user_speed_mode)
> +						   | MMC_CAP(MMC_LEGACY) |
> +						   MMC_MODE_1BIT);
> +			} else {
> +				log_err("bus_mode requested is not supported\n");
> +				return -EINVAL;
> +			}
> +		}
> +	}
> +
> +	uhs_en = supports_uhs(mmc->host_caps);
> +
>   	err = mmc_power_init(mmc);
>   	if (err)
>   		return err;
> @@ -3062,30 +3090,6 @@ int mmc_start_init(struct mmc *mmc)
>   	bool no_card;
>   	int err = 0;
>   
> -	/*
> -	 * all hosts are capable of 1 bit bus-width and able to use the legacy
> -	 * timings.
> -	 */
> -	mmc->host_caps = mmc->cfg->host_caps | MMC_CAP(MMC_LEGACY) |
> -			 MMC_MODE_1BIT;
> -
> -	if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET)) {
> -		if (mmc->user_speed_mode != MMC_MODES_END) {
> -			int i;
> -			/* set host caps */
> -			if (mmc->host_caps & MMC_CAP(mmc->user_speed_mode)) {
> -				/* Remove all existing speed capabilities */
> -				for (i = MMC_LEGACY; i < MMC_MODES_END; i++)
> -					mmc->host_caps &= ~MMC_CAP(i);
> -				mmc->host_caps |= (MMC_CAP(mmc->user_speed_mode)
> -						   | MMC_CAP(MMC_LEGACY) |
> -						   MMC_MODE_1BIT);
> -			} else {
> -				log_err("bus_mode requested is not supported\n");
> -				return -EINVAL;
> -			}
> -		}
> -	}
>   #if CONFIG_IS_ENABLED(DM_MMC)
>   	mmc_deferred_probe(mmc);
>   #endif
>

A few other points:

- Please add the Fixes tag:
   Fixes: 19f7a34a4642 ("mmc: Add support for enumerating MMC card in a 
given mode using mmc command")

- A few lines in the commit message could say what goes wrong: the card is
   left in UHS SDR25/SDR12 at 1.8V while the host runs SD_HS/legacy. It  
would
   also help to say this only fixes the case where the card is at 3.3V 
when init
   runs. A card already at 1.8V on a board that cannot cut card power still
   goes through the warm reset path in  mmc_startup(); that is still open.

Thanks,
Tanmay

