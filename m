Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11940606A685
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oJxIWvWQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4273E60F2D;
	Thu, 17 Dec 2026 18:52:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RjpR79g-xwjZ; Thu, 17 Dec 2026 18:52:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CB7C460FA6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533554;
	b=ZfQyvqIUjs3j5KzN75gZf/qT37ABhlaxCiduL3nJF/e8p8/MbxUqQWPi0xj6Cork7EVE
	 5eYW0nLNauMdpPGiGWP54snB9xkirwBpLCCzxz7Gf6CPlHAqx41kYQ3B8Q0BdBogSub1S
	 vuCjmHaG1a9lhCeRHlmrRh+6eutPpRJDdDtRDl2/6v1aPhXangC4yLcLlpXsfEnxKbngM
	 yFUlmlqDpPbZhJFz8JAWa3BTS/nCvlJWh6EnJqEQMscSm01miOdr3kT83NgWVYocpjYga
	 G4qd1yFIGIci4SXJvjBmXK+4KGEdok27YSpHSFQUjPr+UL0v9C8f2XhTblezzULIhrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533554;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=hKCTLRTpZ1aKoAGnOS+6tAFSwIXfxD644k4mvXE9PTk=;
	b=RmnSVHAIkAZCKVf/r8euNcAAOilszYqs2CdeWXATpAqrsNskMN78g+2Qjt2t0dOPIugJ
	 j+3Jz0z5prUu/slHbDsPJtAXL38XALdik9uJ0zPp0IYna5bM9/MERj5AQVCOX0ZoBeeLD
	 RpvhEfkYIiDAbCH5TnZ1ruKYtTZvEtUdDEAy2s4W8ok5eNpyNWHQGd49PJW06Y6BJENfu
	 ZxhZGIQEL4IapWmZLmb70XjhkxY6pREzUQ5jhKHAPuU+PoWJduLuSRWqf8z5GGkCtBdMQ
	 TUX9aLqrpV+3EM0yYMItEasyQYVSTQWf1p+hF/0SPU40ytguZRsGhxbi8xHvXYe7rmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533554;
	bh=hKCTLRTpZ1aKoAGnOS+6tAFSwIXfxD644k4mvXE9PTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oJxIWvWQOEm1qGyNM9U/43/7wdDKHLa3OOCeTCuvmvyT+5cVmcWyfrdGGDMd9cXbA
	 VZYTOQmWUAySO9yO9yq0S/84O1FJXyrxTrZcdublpnRy1FDWyeeECY0M5KvthkjV11
	 twiDXvxkRQW/trBud37kS5c1FKJre0UgNYk3ACBADjVQtzHQyv3wv+PrP4dp5ykraB
	 cN5/QT/8s9C75kNG6xzfaPGXu7Tiu9nbm/oGnghvg+ue4PP0s85R81iVYQkcsLic7a
	 VAKPqKInGuh+xLrbKe60nONOrl+sQfXZKiv1hiSf09IaWbUlPqmo9B2MEPIDuKFdrs
	 XsoK6z0bvompA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CB7C460FA6;
	Thu, 17 Dec 2026 18:52:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BE459F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B018E40D57
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DijOMlMEYjqF for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:52:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E560D40D5F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70f;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070f.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E560D40D5F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:25 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0695.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Thu, 17 Dec
 2026 18:52:10 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:52:10 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 3/3] ufs: Flush the whole descriptor of a WRITE DESCRIPTOR
 request
Date: Fri, 18 Dec 2026 02:51:53 +0800
Message-ID: <20261217185153.973929-4-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
References: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0009.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510::19) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0695:EE_
X-MS-Office365-Filtering-Correlation-Id: 759535b7-f798-4037-aaf2-08df5c6edb4a
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|22082099003|18002099003|38350700014|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026135527099003|261022075727099003|261022113327099003|261021123027099003|261021133027099003|261021121427099003|261021135927099003|261026130827099003|261022105027099003|261022115727099003|261026140227099003|261009223027099003|261021130227099003;
X-Microsoft-Antispam-Message-Info: mZa903X2erCCufAz5oiiaLApX5ZchJOuC0foW5v0Hjax04X6FHqZnd4LMqbP68sftWajqtrQ6ZS+8I32MomZr7bjoO2ziq9wCn6e7Mcb+TvFAI15L9eckTooFDy5u2WZi1qPed0BnP5J9cqZSH+OF1/0SOdRT/djAWIC4mYxPdbLRceGjSpg7PxrWcA26k+ey0Faa+aaxGviXtlka7Zfl2uBn5MdSaRpfRgS+f/Rilgs8/nqhZYchx139nyA+z4GpTrhmwBuEZ5luM6/qyT+Sq1RYOuVp++IxWsfhMjYCZJWD2ZcoZelabjbzL6oUf9GAhTLiaFV1FlzujBEEug8RsmXmYYIHA1pu6W5O+tkQmiidmM2O6aSzXPNPeY5vIfkUFt2y7/fK/GxZbXSuQhpCCtJylVTmvVuaRKs413/urVb2Mte7J5XaVjg2wx9zRh8pb3KHgeIfG7Fv23OkDFzzx0VD8M8WbnBLXpqkNg/apwhWXHjDk+hGCEP7ZOlUD4LEFEqzXaEwjOTOdM4TY8i7emsTNT8bQKahKYUXC3e1RP0mNiX97QIIQG5VuSpn6pz
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026135527099003)(261022075727099003)(261022113327099003)(261021123027099003)(261021133027099003)(261021121427099003)(261021135927099003)(261026130827099003)(261022105027099003)(261022115727099003)(261026140227099003)(261009223027099003)(261021130227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WZVJ3swNaVnIjaZzf8XCX/6A3aiP1haU0NbldcVirVul4Asxry4759uNQpIe?=
 =?us-ascii?Q?pfmsndrvn4bPkwtkeGHEcmraClkQClf3wEYfAThCrSdYNnxGlLdj7Scjr4PP?=
 =?us-ascii?Q?i2HVACAQFzS+4PkIw6uEc1EqknTS5HQqouofwu32onEoq1EXRqr/z1TDrit4?=
 =?us-ascii?Q?gNNYylSeh52ng981WEGAqZTTPH5XZNcoyRL+M6WiW+JbPaiORdTlBSDuc0IB?=
 =?us-ascii?Q?S8RsS089mcBoNPU1HyKKvLOzNvCE4BT/F/c6Ykg3hQwbmu/OvC9mSBdJiaE0?=
 =?us-ascii?Q?jdaked3StfA1kyj0akkr7CH+dRCgC3Wjcm8Y87CGkTPUd9vJZttUEjmvIPh2?=
 =?us-ascii?Q?MqAFYDHraVpguQScIO/vBST4UsF9e0bxC0hXqIbAg+RHYGCVHfsj4fWX0yey?=
 =?us-ascii?Q?8QuMqLceMRbKPVMZ8snEtFfAaXFFbV9paFHnkuXavFf6jUhr4ju/7+97KzQF?=
 =?us-ascii?Q?I5rqJdk7tICq1ln19+YusGzG9oPl4G7dH7fkhGj+izmhjpCnuxGqsBhw6QRR?=
 =?us-ascii?Q?6l2HWhQUP5or/tY0uLkK+Ck/lwnMHfADloETUgtvZSq0Gqa/jrPpApdzl7AO?=
 =?us-ascii?Q?LnUpQ8NQ0PgDj5gfgiPO1lAYTpAdMTzVtCP6BUmZDBfR5m1kuChoiA97clsu?=
 =?us-ascii?Q?zoEzeHIv845EY3phHmRlurjVFUjQIFf9ER1pqKpc4ayQbGgJTnnozCPxmnAW?=
 =?us-ascii?Q?iIuM0tH+kwXrxl0OyNXYYvkFgY+Mrr4hLvg/LvAr3qgz+MiPyMuTtojgzUbx?=
 =?us-ascii?Q?xwT515N+cA4I9kQ8VH+9ouF+jR1tDJ5n7Oirvt1ri8poTwlA2JZDVkApcSNZ?=
 =?us-ascii?Q?eGVVRnCrALP+AUw9MxWOArRe8aSI7iI78A9UjnP2RX7DBdMVJYTbQZ6zs+d5?=
 =?us-ascii?Q?tZkHZDzFrPR10snc65iSiCB7BtOuSrNJpwKmz5USNSPeUoPAOZ8lnYiYU72g?=
 =?us-ascii?Q?gCfuHlG6T8avwBQQaznN1kIAUfFUpz6Dt9NDmfLAPd1yepun2rLxkzttGHyv?=
 =?us-ascii?Q?K9SCqgQvW+P/0Jg/zZqgTzwRo7ncgL1ZP9eOIJKllYHFStxc97N8L89jkTSp?=
 =?us-ascii?Q?u4sdzhdv8gT40p9+OShjg/Rd/C0xC/oO7HQrz8FGIJkJ2coDE5y0asRNNwHT?=
 =?us-ascii?Q?QvcBGxsc+7xMpruUaCmZJPUscm7tBzYfGlGbAQk1MkuJl4xzzYKY35zoVcHB?=
 =?us-ascii?Q?xS+KnHSNLUJ98iQEU7JhUjH0ov7l4GvM7r4aVLb+f9j2Teww2ZNCfbAAvWHA?=
 =?us-ascii?Q?Dhd7nCOTaVT/HzFgvL2kWEaWN+dcGPGfXASl0qjD4lik4GuDQVidSgeAQdFQ?=
 =?us-ascii?Q?gatsc0MYNLVEwIEhAyh48HPzLOK0SbBJMaIwK87mBR0VVDhKVCopsAKxhCi8?=
 =?us-ascii?Q?06Q0OnW/kWTOwBnWAkkNlFip5va8Wpd2r+BtFuiXjjJDyLKn1C7En4iX4g/b?=
 =?us-ascii?Q?2f4wsEjV/SuolYnuOOjNgLG9Lqh4OTQxPP5S1dqkndk6hqu/v8cGUxYOWerV?=
 =?us-ascii?Q?4d1zJQ4rYKdS07M8vpuZbo1NQjw/xDw4VidnJDCYUkOYKMIDJeeKbiuQ6KDb?=
 =?us-ascii?Q?mi7kV2kl6wWqNMPHKJ4U9iRvNTSoXftwqT+1A6Kq3dtp+nHrUSMyktQYOOig?=
 =?us-ascii?Q?1tVXdP3/1b0qFUPvkwhLn+D0XUXIgP+bKrNLw6OL84ka1DkbIGaswLA6GyXd?=
 =?us-ascii?Q?EaFEl7cOQ0P2facA/NhP39yIswI0lVb81beCxmfW2hzreUeHOifgLT//hMza?=
 =?us-ascii?Q?sHKWZ2bZI85z3i2bhQ7fY/ry6CXBQQI=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 759535b7-f798-4037-aaf2-08df5c6edb4a
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:52:10.6886 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 39Tz7hCUK0wJp93dsaozYJ1SUon+P6a1B5RoPRtVnb84dmrBe1icuYoKSCcJcqyZvjN0kkOQtT9XUd+z4BQYybaCH/w4uE8FdXBoR0qXshE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0695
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ufshcd_prepare_utp_query_req_upiu() copies the descriptor of a WRITE
DESCRIPTOR request behind the request UPIU, but flushes only 64 bytes,
which cover just its first 32 bytes. Without coherent DMA, the
controller then reads the rest of it from stale memory. Flush the
whole descriptor.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/ufs/ufs-uclass.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index fce7a050f47..4745283b259 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -854,7 +854,7 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 	/* Copy the Descriptor */
 	if (query->request.upiu_req.opcode == UPIU_QUERY_OPCODE_WRITE_DESC) {
 		memcpy(ucd_req_ptr + 1, query->descriptor, len);
-		ufshcd_cache_flush(ucd_req_ptr, 2 * sizeof(*ucd_req_ptr));
+		ufshcd_cache_flush(ucd_req_ptr, sizeof(*ucd_req_ptr) + len);
 	} else {
 		ufshcd_cache_flush(ucd_req_ptr, sizeof(*ucd_req_ptr));
 	}
-- 
2.43.0

