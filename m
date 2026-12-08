Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1451B606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 06:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gMjWk9J6;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vmAraIeH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D900A405DD;
	Tue,  8 Dec 2026 06:37:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U3TS8NGB3FUH; Tue,  8 Dec 2026 06:37:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3A20B405E0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796711876;
	b=fMrz4ht9+14AmULCKwA2BWl0+tJXmEpzpIKMZ5GxH9z7AKJKPqVA//4onkr6pzE3Au8B
	 UC2t0nvCwIpzEzNtNMWuBVrOKiNw7GQ872gHtshVV0P0BiPNequWXXDImHrm9YqqdTWPW
	 aaTjam90lQgLnlHjbKUuXHWjgf69EzOis44DfqxvJu1QOvL+I/kFq4SsTHP0G+mr+r4dh
	 BW4r1DELTnO1bfdn6N9+kyxnLXEeCMoBZPXHa5g0kxjf2T8OuowDduIvaUk8vQIMytgmR
	 NNzx8LFgpFOn9THxFn9umGroYJxf8KoM8hlrpNaC4AqeWuJGfmDcSWRKoRpCb0cRt9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796711876;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=iOvppluYPOY3K50UBwTRRN6/Npgr8JUyTJ/mK5yuYP4=;
	b=Oqg7Do+wx8DSU49rP2E+5w0lom691uh/fOlcaNFZq/VAnRV8/l2GYGaFFYfZSgAMqSTI
	 KIKmANkE9L4eRD5buEer79UPW6atKoqHj3Dn79nhsgDYrYPtFzeZEKeyhuWuvoNc2kYDO
	 0iYa3mZr+btYXL57uclyHeyJVnlMdjca/tOtud3TBolpt4uL5MNGq5PQzraxtSG8jSxDx
	 vV6QksuSuca26YdFH9C/60V1UVJZzIWWIYz3hC3ktRU9TaaJbHdEMNkm1x98Jrzsy52ed
	 NbT4ThInJ2v/OH/7coOj8XOd6QKodBClFXyS8ikIbIcsPqKpnxsZPuaZqlXybvER56Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796711876;
	bh=iOvppluYPOY3K50UBwTRRN6/Npgr8JUyTJ/mK5yuYP4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gMjWk9J6xoUOb3z63Ed4InhrWRHZrwRDOAj9DkNTIbLvElYtgo5sl7wOe6RplPg5L
	 fTZU8s3u/qQDx4IAa+eZUsOMlhuOfLzIxwgGLvvvnzdy4MuxnNnXU5QY5019B0RvA5
	 Y6EMqB35C+XVYzJIQZ99J17lX74SyFI93fko6OA/Ran0Fyc+uTQxr+3BmTKEsHyoY2
	 0rRP6/KGuZLvpIyuw2LbSHJVxTKm3IuwGeGg6Vzl6qtY8EKslpj70E8/rqQUbUGOAe
	 OnpOz4/rjrDX7Zk7+QSijMtDUy3Z+ll8ZkJ4FtoreDM1wmuLILb2fsY5SdwTJPe2v0
	 npTY5zwqBnJ2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A20B405E0;
	Tue,  8 Dec 2026 06:37:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A913D49E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:37:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9AB2180FAC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:37:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DP9KDcWUVblD for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 06:37:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4120880FAB
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vmAraIeH
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4120880FAB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iOvppluYPOY3K50UBwTRRN6/Npgr8JUyTJ/mK5yuYP4=;
 b=vmAraIeHb/SjvLFFwqiUT1M5tgOp2IPzaIkBHPT8QgWw+JY1wuhkjc+aBcJ7GAbK0QWLh2LZ1v/VKEtFGWWJ8V0eY0UDHr95et8oWzBOa7hbj9g3NSaPOsT8nLtkUfRCOiIfxwEqCV+HRTT6LSH+SgDNZfMihvjRQoAfibA4Zyvu02M/lAByW8DG7pr1tKreKxszer7hIpqE9v7BulKqC4wQt7JUvSeh0wNydjtCmEsX7azfaetkQ++UgXvi68Ul6AO0UV/m+joWIgKkR1Q8/c4fyskr1qwzwUEPuDBMgHRUF2lca8LaV1g3jtud9tMJ+hypT6FQm0AHyYg3qTj+Lg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by VI2PR04MB11051.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 06:37:46 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 06:37:46 +0000
Date: Tue, 8 Dec 2026 14:42:58 +0800
From: Ye Li <ye.li@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, peng.fan@nxp.com, uboot-imx@nxp.com,
 alice.guo@nxp.com, ye.li@nxp.com, carlos.song@nxp.com
Subject: Re: [PATCH 1/3] spi: fsl_lpspi: Add NXP LPSPI controller support
Message-ID: <axem8ppdamR9vX29@shlinux89>
References: <20261204104553.791059-1-ye.li@oss.nxp.com>
 <CAOMZO5AkdmHpCrQ6fnTti-yPwenvNq=eVFJ3=rB7f4k-TT3oSA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOMZO5AkdmHpCrQ6fnTti-yPwenvNq=eVFJ3=rB7f4k-TT3oSA@mail.gmail.com>
X-ClientProxiedBy: SG2PR02CA0140.apcprd02.prod.outlook.com
 (2603:1096:4:c9::19) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|VI2PR04MB11051:EE_
X-MS-PublicTrafficType: Email
client-request-id: 39bbd38a-1fc2-42c8-8d97-d77a1668a101
request-id: e797adf9-b435-447c-2358-08df54f5c527
X-MS-Office365-Filtering-Correlation-Id: e797adf9-b435-447c-2358-08df54f5c527
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|19092799006|42112799006|376014|23010399003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261021123027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: gzWQVGRCD54yKNWVBwZXY2LYChXxVv7ONlcr7tY8idAC9WboQMieOw6KO8GFAeAWFCTyz8T14bIN0S3dMgPdhYVg66vt5H1iJzwLzw0qNLwTfpfBbV3p78x40kX4vMERe0R7quPtoB10AOV5Etxc6OPxFu8QGwo45qZ68OoLa8P3GFQDmnpA6RuVD+EA8T63mocaiZqbRfDaeOoRwvVMXgceaUrvcWxqhBkRs6UOiAyYh5izxDBTMEzMMPJhUIJcxalOYrDWUyrg23bukBxfTld4hdBpQJiddcIH9Obe5pbGaL3n8+HHNFfAFuzgf3DHGrB4PURBGPf2slt/JG6pFGrq9wC6iZWY9QxMoLl2EQAJjk6T1/MgcvD+R0Qreiqjn20IR2hEUe2smj71iHOIW1K9mEBf1L4DglATOgVAuvrCPB+XrT05oB/2kr6dZC1y5rLEE8S49GKo64B9COxhZsHvut5g+pJFcgKjr5WHDzGOXZEmqmEiEOwdGB867z0o6MPVUr9I4ifh/i47/eTLp4yiKEbmUWnaAcd/guM3gch2cE0guimoXo241zbjL09iNr+z8K/j/CAAJmEglyMVeDb9+rKdgond+azTxkovFVJvHcZuHPjG5Iths/3bWKC3lG7MDgosG/CTJqg9rzTBQUTKQspF71jCxX8CHKtpJIU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(19092799006)(42112799006)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SVo3Z1lSUEFaMmg4c3hlZ2dwSjlDb3dzRXpIZzNaOERWSllTU3hoTDdvVDJi?=
 =?utf-8?B?a2syei9BSEJWb3BVeTRFWXVZKzlTTkp0eDdhTTAzQmFxeFpsSHpvNUtZS0JQ?=
 =?utf-8?B?TDI2OXpDbEdJMUhtUmxvSWs3NTVtTkVnZ0UyNk5pQXV1aUZuRGJZWXV6L09X?=
 =?utf-8?B?NzNoQVp4K3NzZm1JZ1VFTStCV25hSUFPQ3R6SDB3c2J2MGM3b1VNcWZkVldX?=
 =?utf-8?B?bCt0cVBjV1FaOEJ5NTRFWmU3eG00TDhGY1BHRTd4UldEOFhQODhiSUwxSnF1?=
 =?utf-8?B?aXcyUWZ1RkJCcWVLYVRKUGV4Y1BSNk42SE00OVBRSnRpc1RSWEZDNWJLZWM3?=
 =?utf-8?B?ZGdGcHI2aFpkNHpnSUFnZUpkdVgyUHVhY2NRWUwxd2VhUlQ4VWFhZTlDejBu?=
 =?utf-8?B?ZTFzc0YyWHB5Y3hhZ3RaTzVyc0lPelM1dXdpeGcwWkVpOTBNekZMSXZQKy9m?=
 =?utf-8?B?aEhoTWU3NHJKaHg1bGVJejBKSllWaDV6MG9iTm92aXh5Wm5HaFVqMG5JWjhk?=
 =?utf-8?B?WHB1Sm1uUDFmbXkzOEV0WktMbWsybGR6UWx2cjUxQ25rZEhGMlgvU3hvWkdY?=
 =?utf-8?B?eTNPbGtzVEtFQjBrSXRMMGZMVlRheEdwV1dXcjc4S0RwV0FjUTVaUStnUHgv?=
 =?utf-8?B?ZVdQMjluek1wM2g4RU5tTjQ5TVpCQzJNeFE1L2lDSU5YSVhyMmNneWdJZ2RW?=
 =?utf-8?B?d0pMRWQva2VEbVpuNG1oSVNncFBZdCtyR3hmMnVTeUN2YU9KTWR6Z3VjT1dV?=
 =?utf-8?B?azF0R3Z4RkYwWnl4RW9GTVhneHowZHhsMTV3ZUV2YVdtVE85aGR6ZHdDWXMy?=
 =?utf-8?B?TEw2QnJYV1ppSVVvU0dIa3V2TWJadmJ2UE5ia3g4WFI0dHFPdzJYZUNvdlpT?=
 =?utf-8?B?bFc5V3YxbVlqWDFPdlFpZEkwNk0zRFlpc0pJWGsrRXhqRVRZb3FUYVdJenQx?=
 =?utf-8?B?ajIrdmpsdzFCMzVIYXpvOXd6bmRxYVVNb2d4YjNJdzUvRlVLL0NVZUpiRG1D?=
 =?utf-8?B?aDJVRnpYQ3pYcFVqZ0ZmL0lpcXY1dkJxUWJ6VlQ0a2xZK3ZET0JvT1lDWHg0?=
 =?utf-8?B?WjJZNU5YcHJSd2QyK2VGTkFTcTNManQraTFtUlpKUCsxckdocTZNZitQOUZF?=
 =?utf-8?B?SVlEMFJxMkF5N1ZSMDdYbllhUkdvMGFSQjZucU93SU8vN0kydm9VRVlFM0lG?=
 =?utf-8?B?Z3A1dW9WTjVQQlo4RUtZWUhMMnZBcmRrVUVQcWhlYjE3MURSVmg5dHY2c1Av?=
 =?utf-8?B?blQwVTA5U3V6Q0FpWUpUa1Jienh3dVU3d0VwZUpYM3hNbXQ5a3BMMDdQcnly?=
 =?utf-8?B?TjRPL000czREUGtJZmFpTDZyL2I2YmFwYUQwcnJ2U1RwN3o3OGhUSThNa3ph?=
 =?utf-8?B?d3EwclRrVklaZDBRNm5SNXp6MEc3aHN5RmxuZUpsVS95dXRYMGZrU0pZNUJi?=
 =?utf-8?B?YVNGVmx5UWd0M2FmM21YRlQrK0srYzBURC9XNDh1L2hEclR3bEw4MVZBcmox?=
 =?utf-8?B?SUtWTzhxMVBSL3ZVRGlNNk80MWxQekhIeWtGZ2JtWWFqSjFiZkYrVi9EbGpm?=
 =?utf-8?B?MmI5bFVZMUdqYXI0aWZqTU8yTVRrQjJOSzE1cjZycnVhVE5Nd3JtZ0YxL3RV?=
 =?utf-8?B?L3phT1owUmhsKzEyeE94UWhTeE1BUGZLbU1iZko2cDBFS2V1SVBJenpvSk84?=
 =?utf-8?B?WGlENW9sR2l2cWZpekNyQUxpTTNoUzB0eUZEa3A2NnpwT0V0aVU2b1ZTMUdK?=
 =?utf-8?B?RE4xUmNlVld4ZmJnNjIxMG1reFBka0dFLzZWbHVnRHVodG8rZ2VLRkpZNmVS?=
 =?utf-8?B?Z0VXVXRSMXZqelNmOSt0UGIrakxSdUF6U3RYcUtIM2k3Q2kxeWtNaWhkZEpo?=
 =?utf-8?B?cURTaEw2L0tlV1BHVmUwS0ZmWnJlRG53NGE0bkc5VWxUdVNqQVdXSUw3MHFE?=
 =?utf-8?B?aytMd0ZuWGNjeUNxZE8vR2xKMXlQcFhiR0hrQjRnLzhnNDEzTVlQQVFUakNR?=
 =?utf-8?B?WEJ4SjNPeFhlMWlLOENVeWlNbDdscTZLYXhEbkU5SUczMzkyQ2NVd24wVjZx?=
 =?utf-8?B?NSs5aW9OTXdHaWF6R3ZySE5SWVl0SDZZTU05djZiZXNrTGdWeEN4ZXg1cUFI?=
 =?utf-8?B?OXI4Z1VpelRLaTkrdUNpeTFsNStiNjNVMXQ3YnZUT1YxUlJwNXI2S2RaKzRU?=
 =?utf-8?B?L24xeDlEclNlWmhPYWFON09kSUtxbWNkNEw4WTJlUWN6V3lXL1orM0FHSm04?=
 =?utf-8?B?a3JYYUtlWTcvcjZScEE0ZWNleUJaMFVseUw1TU1YZ3BqMjBpMldOTTVMOCt2?=
 =?utf-8?B?elRadzJ0N2dHQjdZaHVMd3ZtRUFJaFFadkpVc2QzSHlLTVRhbzJPZjBCV3VZ?=
 =?utf-8?Q?Xo6BqDAHemdMqkik=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e797adf9-b435-447c-2358-08df54f5c527
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:37:46.7946 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: anSCS5a2UCo9Vtel02boS+3ySHQT844cy3lcTx/WcTlzYnjvwelLJpsCooQq3T7EuEQQvvV+h+WQWrnyOlGnHq8dRenj54M2zFf7ekF8gXc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB11051
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,T_SPF_PERMERROR
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Fri, Dec 04, 2026 at 08:39:08AM -0300, Fabio Estevam wrote:
> Hi Ye Li,
> 
> On Fri, Dec 4, 2026 at 7:40 AM <ye.li@oss.nxp.com> wrote:
> >
> > From: Clark Wang <xiaoning.wang@nxp.com>
> >
> > Add driver-model support for NXP LPSPI controllers.
> >
> > Use GPIO chip selects and per/ipg clocks. Support polling transfers
> > with 8-, 16- and 32-bit words. Native chip selects and DMA are not
> > supported.
> >
> > Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
> > Signed-off-by: Ye Li <ye.li@nxp.com>
> 
> > +config FSL_LPSPI
> > +       bool "NXP LPSPI controller driver"
> > +       depends on CLK && DM_GPIO
> > +       help
> > +         Enable the Low Power SPI controller found on NXP i.MX7ULP and
> > +         i.MX8 SoCs. The driver supports polling transfers with 8-, 16-
> > +         and 32-bit words. GPIO chip selects and the per and ipg clocks
> > +         are required. Native chip selects and DMA are not supported.
> 
> Please enable at least one user for this driver.
> 
> Otherwise, it just becomes dead code.
I will send a v2 patch to enable LPSPI7 on the i.MX95 19x19 EVK. However, this SPI interface is primarily used to connect an audio card on the EVK, and the audio card is not installed by default. Therefore, enabling it does not provide any practical function.

At present, LPSPI is being used on some customer boards, and this implementation can serve as a reference for users who may need similar functionality.

Best regards,
Ye Li
