Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19E1606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=P8M8hG3M;
	dkim=pass (2048-bit key, unprotected) header.d=digi.com header.i=@digi.com header.a=rsa-sha256 header.s=selector1 header.b=XYRoADe+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1024840B65;
	Thu, 10 Dec 2026 02:06:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Vj0v9rV4QAC; Thu, 10 Dec 2026 02:06:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D961740A80
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868360;
	b=G8KlV9+cZbNX9AO4g5heTguzWkGyvU/OxX4lP7vzrDMkURnGIyXtKp/A3GT1NIYnOr0c
	 cD37oiWbVZFdk7yHhfvrV00TLXpNAZoHfk7fQL+9cau+Gy4oS8wtVqteAcMKCz6uLSrTt
	 xpSR+eGu8NpI96RM47pb85A6i7xi+FNQjCSl3vYPrfxgSpzHF1WX28S8XK5me+5Ew65Ss
	 w3axmKbBQBX7K3T7uPnNurtA0wxMgPDQ5cSvypLFvY4Mus0CKhSfOSqAkV7bniHVpMREB
	 Grq65C0YGHGNMlWKGKYExvJyyTzGVJyzEo13uvPxhSV6P+UDIhfmcR+g5ySI6T4hJKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868360;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BESS-ID:X-BESS-VER:X-BESS-Apparent-Source-IP:X-BESS-Parts:
	 X-BESS-Outbound-Spam-Score:X-BESS-Outbound-Spam-Report:
	 X-BESS-Outbound-Spam-Status:X-BESS-BRTS-Status:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=b3tDrgYo54GOHd/ed1NIwt9xTfUz+eQydEz9lEymghE=;
	b=m2UXjw7e13CvQEaZ+mdxsrFC9bpvYpb/TM1aas75AxkGVEzJ+ceulPdaJVu47WsyisMp
	 2EsuAdEQ4hfBxPvA1XOnbeYACxP8Y8abMwpYBKNSy+C1UBU4AQGGIxG0zD9RydcKt7581
	 IuSB2HlpMyLktZ4o8+JZGUzaRsikGR4+9/7v+9kRpdwmp9LZPDO3e+eNhlJa0v4KhISkd
	 GXhbTvGcxbECqf1o0UkjgNii2oABO+Mz/Zv3fuJaOSQSY5+thNY8TIX6DkGRW4GuA7TAG
	 a4NXxqBfOrWPCn06d9AMYhgN1vJ6HXN9zfsj6cYkAxXhRRpMRqyyO5Mq7IHBQ/7yogw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796868360;
	bh=b3tDrgYo54GOHd/ed1NIwt9xTfUz+eQydEz9lEymghE=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P8M8hG3MneJFevqsEJyQDyepqlcjRBX1f3U5aI3nLydfsfiMD8QEg+F/7JWKAAxgB
	 yBgq0gCD0TxMoKFtGrR7aFN7ZEdC2fKM/buNstysqI6LiULJMfRCyPG5gKHbTQv5ut
	 O84niocsKYf5B7AH3MZpV9R3QRRvvJ3GamdkCILIo8vKV151qXRMWVYF6rW5UTelWM
	 vnpZvgSdOU4lkUyXr/p7iFryxH2/RWJpA3aCvF4S51YCrBwn+SwgzirSKIUDObYvBZ
	 D9i1HtUP7ByFjysd/S9QIaSi1fysGMnlm6aOKTTVmaRhVEwbZxQcSFdM9jpcc7OmcZ
	 GofKDlcY1ewvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D961740A80;
	Thu, 10 Dec 2026 02:05:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 30DEA426
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 23:29:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2302860822
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 23:29:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cXP6x33__F-H for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 23:29:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33C076080F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=209.222.82.137
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.222.82.137;
 helo=outbound-ip199b.ess.barracuda.com; envelope-from=arturo.buzarra@digi.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=digi.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=digi.com header.i=@digi.com header.a=rsa-sha256
 header.s=selector1 header.b=XYRoADe+
Received: from outbound-ip199b.ess.barracuda.com
 (outbound-ip199b.ess.barracuda.com [209.222.82.137])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 33C076080F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 23:28:59 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11022111.outbound.protection.outlook.com [52.101.48.111]) by
 mx-outbound21-244.us-east-2b.ess.aws.cudaops.com (version=TLSv1.2
 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Wed, 09 Dec 2026 23:28:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digi.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b3tDrgYo54GOHd/ed1NIwt9xTfUz+eQydEz9lEymghE=;
 b=XYRoADe+KiAU4SnowFM19MKpKoTVVcVFrB+0RIjzmn7mo9nJWQiVGp9QIxFyeeveJOzNiKJF3xPpmUkbUCfBo3fbG+0zkSisugwxagrVrgmcQz/1FU6HBwYHAL951aWESgFQYXJ+vgAv8haqaGDcndHzfagqOjTP8IYQv5s9uxHwA44549xiqhr680tHc3YQvkHdQ1z58f4hEUHeaWVSAjvR8AMR7smWcJoJAOkaoh7XGRS+8z1m5E4jiLjozejDqz9BsBHU7bly3GHIssbBb2Bk4Y3PbU9le/NwHyj2UrXuF1pBhsRNGByANSz838VQmlAksy4VL1vzi8rb323ZEg==
Received: from CH5P223CA0003.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:1f3::19)
 by PH0PR10MB7077.namprd10.prod.outlook.com (2603:10b6:510:286::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 22:55:04 +0000
Received: from CH01EPF000BE947.namprd02.prod.outlook.com
 (2603:10b6:610:1f3:cafe::6d) by CH5P223CA0003.outlook.office365.com
 (2603:10b6:610:1f3::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 22:55:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 198.51.192.30)
 smtp.mailfrom=digi.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=digi.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 digi.com discourages use of 198.51.192.30 as permitted sender)
Received: from HPK-MSS-XCH19.digi.com (198.51.192.30) by
 CH01EPF000BE947.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 22:55:02 +0000
Received: from localhost.localdomain (172.26.106.200) by
 HPK-MSS-XCH19.digi.com (10.10.8.195) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1748.39; Wed, 9 Dec 2026 16:54:59 -0600
From: Arturo Buzarra <arturo.buzarra@digi.com>
To: <u-boot@lists.u-boot-project.org>
CC: <sughosh.ganu@arm.com>, <kory.maincent@bootlin.com>
Subject: [PATCH 1/2] tools: fwumdata: Reject short metadata writes
Date: Wed, 9 Dec 2026 23:54:37 +0100
Message-ID: <20261209225438.48744-2-arturo.buzarra@digi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209225438.48744-1-arturo.buzarra@digi.com>
References: <20261209225438.48744-1-arturo.buzarra@digi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: HPK-MSS-XCH19.digi.com (10.10.8.195) To
 HPK-MSS-XCH19.digi.com (10.10.8.195)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE947:EE_|PH0PR10MB7077:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d9d7355-2d3a-4e3f-2934-08df56477577
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261028144727099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|261022105027099003|261102123227099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Ly2kNJN0xqI7rkMMkA9E/gASel4Kw2Eai2BslqUxskiLzGUHg0I6evuNRkR7UVVJ2KwxVQ2xlIIMUjSoVOH26GGbzc5/AQcKA8zqRWiQ2tTl5c3zey2qt1PbBRJIhyomb1VpbLGn+6i+WLzb6WPzlvTF8YhVgYtKT2a4IMKuhK2vL/Inf6Z5Glaa2WgOPlIjwXfY6o72OLUkF7EmtJ9invQxzWZh7Dklq79cr7NbE9fBENzV+bTelO+w9ewJJ9UuH5SlX16XSHPOLw8r5MeY9BSDbv0abvFqTMAu/HVbRfROXCIVvE0U8LEicVzcDCMCmfpitl9wluKEF6IdJOH7ghQBhsLcyt1gz/ERsbDtRfBI9d5E3J25o0z+lgT8nZhOstnWrqKWVwc7vZlLHNNNFoZ0VjwdAMIktSrix2OTwjtFheRSBWwdpxghfKn6cgU8YIwvIidgYpnlOPmLLP6LYHCVYTOar1WeQmo09c5wovgx5pABTGTksxbuU1exdzO9m3VuYoiq/U9rbFV4AGnZW2b0/h0Bb+610NF6o5K1cXeI35rVmY0XN3Ym3IfOjJc6xBwlu4++Uh4j1+9IQtqEqsHUGNplY5SMUtwPpUVDDaF6JrPYwqQGvPXE+Rpb86ShMevtAasx+vldNdbuEWnaMKK4oHk2xIFkhZ064rGjj5Qcit5gKvMztLHii2/kqNw7SR/S3tNpXAbl4vqhoZUexg==
X-Forefront-Antispam-Report: CIP:198.51.192.30; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:HPK-MSS-XCH19.digi.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(261022105027099003)(261102123227099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1wVEmfYavu/uNHvc2VYmf8VF4dDAgVj3vUWHTmwJDM8swDe9XiggKegh9z1u+8v6Riu1j8OxBEL8i6+KodNHVkSV9ClM2BDgy0n22u4HGW8qD+M1gLR004eeB4NcGr5RHFpogdJwa3DOZJiXP4RpdmneWDDeEYs9gtVg48nd4t9HpefMjNF8HBEvYf7rYiqHwgPQ9kjw221GuDrZ7j0np9qfNnNhOBdF9DrHr6p2u435v8spi+U1DWvahFNeMZ+ZGIHdPm9DCit54SMDT3rWaVix/jkVxea2JAkAsWfrjl6ZX4jWgzqkZn3hIqcvpjfQiuF989ZQokNdrcPXhGV4kQoKyNmWLJP5cu8TvdtaqslOmxoyhh6FeNcXhjTjypF52vkd6pZOFk9rqBiRNT3YDJzzh7nx01liD+tGog4pe+EfnEKuRp1W1Trme8NJwp1c
X-Exchange-RoutingPolicyChecked: OPK1xSegIK66YuUVxlCyZg6dusNTgYqtLs4UKlbJX6/Qdy/noTnS/9HvbxGDolY38wq6mjTIJ5cK47jFmfN+l54u+JytpCdkPRtzo7OY4hUixfN3+pbarqjpu5nJ26OSBuQu+4oBeGXRxXo/RS7YV3Z5gfgSIYjqhVn1dHSF1c63WTOr61RxFRjnDWquNQF2LOGVjXCbeyJQpxqECXSBtAZNBgQ/V7dxPvQmdUCz3Sq2AB6h0m7/0BGLKYcw6MvlTEwWlUBsOmiwk6BO7dvW/8pnLhr+8I4wfQA0V3GEC7S+gHFNQ2Kg0NilRexs0y68jjJLAI6lDVHp6r+jJ41HTA==
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:55:02.2958 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d9d7355-2d3a-4e3f-2934-08df56477577
X-MS-Exchange-CrossTenant-Id: abb4cdb7-1b7e-483e-a143-7ebfd1184b9e
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=abb4cdb7-1b7e-483e-a143-7ebfd1184b9e; Ip=[198.51.192.30];
 Helo=[HPK-MSS-XCH19.digi.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE947.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB7077
X-OriginatorOrg: digi.com
X-BESS-ID: 1796858938-105620-15696-6428-1
X-BESS-VER: 2019.1_20261207.2037
X-BESS-Apparent-Source-IP: 52.101.48.111
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVoYmhuZAVgZQ0NjA0MLAwtzSwN
 LY0sQoLcXM0CgxxTTZ2NIs2SA10TRNqTYWAG57yUZBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2,
 rules version 3.2.2.278181 [from 
 cloudscan10-179.us-east-2a.ess.aws.cudaops.com]
 Rule breakdown below
 pts rule name              description
 ---- ---------------------- --------------------------------
 0.00 BSF_BESS_OUTBOUND      META: BESS Outbound 
X-BESS-Outbound-Spam-Status: SCORE=0.00 using account:ESS112744 scores of
 KILL_LEVEL=7.0 tests=BSF_BESS_OUTBOUND
X-BESS-BRTS-Status: 1
X-Mailman-Approved-At: Thu, 10 Dec 2026 02:05:55 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A positive short write currently reports success and may leave an
incomplete metadata copy. Return -EIO in that case and preserve errno
when write() fails.

Signed-off-by: Arturo Buzarra <arturo.buzarra@digi.com>
---
 tools/fwumdata_src/fwumdata.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/tools/fwumdata_src/fwumdata.c b/tools/fwumdata_src/fwumdata.c
index 44195ce2bf2..7f89902dfd0 100644
--- a/tools/fwumdata_src/fwumdata.c
+++ b/tools/fwumdata_src/fwumdata.c
@@ -197,10 +197,11 @@ static int read_device(struct fwumdata_device *dev, void *buf, size_t count)
 
 static int write_device(struct fwumdata_device *dev, const void *buf,
 			size_t count)
 {
 	int ret;
+	ssize_t written;
 
 	/* Erase if MTD device */
 	if (dev->is_mtd) {
 		ret = mtd_erase(dev->fd, dev->devoff, dev->erase_size);
 		if (ret)
@@ -210,13 +211,15 @@ static int write_device(struct fwumdata_device *dev, const void *buf,
 	if (lseek(dev->fd, dev->devoff, SEEK_SET) < 0) {
 		fprintf(stderr, "Seek failed: %s\n", strerror(errno));
 		return -errno;
 	}
 
-	if (write(dev->fd, buf, count) < 0) {
-		fprintf(stderr, "Write failed: %s\n", strerror(errno));
-		return -errno;
+	written = write(dev->fd, buf, count);
+	if (written < 0 || (size_t)written != count) {
+		ret = written < 0 ? errno : EIO;
+		fprintf(stderr, "Write failed: %s\n", strerror(ret));
+		return -ret;
 	}
 
 	return 0;
 }
 
-- 
2.34.1

