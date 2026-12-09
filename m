Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F88B606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hWG9FWGH;
	dkim=pass (2048-bit key, unprotected) header.d=digi.com header.i=@digi.com header.a=rsa-sha256 header.s=selector1 header.b=QfgZhZdo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D641B40B43;
	Thu, 10 Dec 2026 02:05:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MqkvOl3JZk4K; Thu, 10 Dec 2026 02:05:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 92B2A40B41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868356;
	b=DH4KVBNWzN+SKE60U/qYZdzTNQNwY9goSCYYI26MlkFCxPR1VhCvVuSTn0FxLYUMjJB3
	 0d49qEF5vdpL7kiWNlptUD347F2nRG4cXLs+JwqbDhGJSpNP9Gu9tByr4kdCg5QOytCKQ
	 dBPV/p8Cn96PsFGGaE5/URyd4G5blhIKIbXHfPIUlW9NL3+LcpncGtIJIbx8219lCXCPn
	 iYH0hDShtI9+O1WrpswLWSdvPU4jWwWnTH0gtQecxVirjf3RcUOd/BEdF4gzdENqDouFU
	 p5wdU+lFfJNf+hObOiNnH4ro8mXCbBXRy6GPE8ZpzCOC3TTPLABYO9ALhuq16mShsKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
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
	bh=PssjbIGhqcUNIbbuZzn9I4EP9yQrO/wPzSddfboRS4g=;
	b=DCq4mhPa/ApT2fagyZUSoz6IQzXfIxbldqhNRV+PahTZTIMOPorhIPm2GhOnOws7sSQz
	 Zskguf5mwVSdbS4IR3XvTo/JPPb3UOr0EgbOZ+ccwRTMSc+LlBVval6wNcOKSjQP95x2O
	 D3lCffrFN+/QNkXceDRtznwi02UjiwHfmx9FmmPVcHl7CyvyZfTXP/nBQgandDRTbtbw1
	 t+uCGlwtYPbXBCOmAyGcXHoXeyvvfUyrtelrSMyqRBtfgb9SrkiWu9UrRl7PmJJQbUZI4
	 /B9A5MdZY6lW8+/0mnwAU3wW1F0NeYaS36uI8mzjI+HIyi9mypitfRo0Ml9Lj8R7WQg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796868356;
	bh=PssjbIGhqcUNIbbuZzn9I4EP9yQrO/wPzSddfboRS4g=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hWG9FWGH5ls0VGqqi5UGKG45UyjW2FEhn4FdvNbUENIiohDAjoiVs/vBe3OUjPtZB
	 VaWGtO3u1HlolyoEcv0mBwLmrn4U9HDEf3nww5OnSDwmnlD65AGNj+uOparfWx616e
	 G+dkSTNixGIqgMsizL1o4XsqsckanAguAQYUxafT96OTP+H4jg5ilh9czGUEi9tZo3
	 v5Tiq6NkdhQQvAZSZw0g03jdGa2C/xjDtjkc58bwhLwQp/eIZepLzB/J4eIBfuXDDQ
	 snmDJYQtVkDHjzc/zuDmznn/QSFVuYMycWFdnVElGOdGRWk0Rme5q0zwwj27/Jg8ku
	 x0C+Uw89PXv4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 92B2A40B41;
	Thu, 10 Dec 2026 02:05:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 190ED317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 23:27:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F2E3940602
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 23:27:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rOx55L1v0WXs for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 23:27:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D4EC140601
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=209.222.82.137
X-Greylist: delayed 1967 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 09 Dec 2026 23:27:55 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=digi.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=digi.com header.i=@digi.com header.a=rsa-sha256
 header.s=selector1 header.b=QfgZhZdo
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.222.82.137;
 helo=outbound-ip199b.ess.barracuda.com; envelope-from=arturo.buzarra@digi.com;
 receiver=<UNKNOWN> 
Received: from outbound-ip199b.ess.barracuda.com
 (outbound-ip199b.ess.barracuda.com [209.222.82.137])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D4EC140601
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 23:27:55 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11022103.outbound.protection.outlook.com [52.101.53.103]) by
 mx-outbound19-92.us-east-2b.ess.aws.cudaops.com (version=TLSv1.2
 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Wed, 09 Dec 2026 23:27:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digi.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PssjbIGhqcUNIbbuZzn9I4EP9yQrO/wPzSddfboRS4g=;
 b=QfgZhZdohxQpG85mo58aY+L6QWa/7nmLB4TyyGEdFgX5jJdKyDsrArLuepo2wxgN2S0vu9EFD7uRuNashkEPaG0FrwNO6M4j9AOkugDOh78LeI+8qIAGgcFqG+4wbheCTtdpfSf+Zemmmt0P32k/mCjgDZKLJsOIsboZmpYGDhdJRGrm4eBO6CAiDatuUABhAsfBl3qowjGlPwUK80Qle27/YN6oGFGdE19qI3yo48DmNFujg3w+VQ3aWdF8IhrUErYPfbX5I8RzbGG740/LfY01ykY0cLLxJ55ID3pnXvvERht7IyWhGaiGRF995yUcdyIK9HWcyIfSQg4XgzqIzQ==
Received: from CH5P223CA0007.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:1f3::18)
 by LV1PR10MB529446.namprd10.prod.outlook.com (2603:10b6:408:510::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 22:55:02 +0000
Received: from CH01EPF000BE947.namprd02.prod.outlook.com
 (2603:10b6:610:1f3:cafe::ab) by CH5P223CA0007.outlook.office365.com
 (2603:10b6:610:1f3::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 22:55:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 198.51.192.30)
 smtp.mailfrom=digi.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=digi.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 digi.com discourages use of 198.51.192.30 as permitted sender)
Received: from HPK-MSS-XCH19.digi.com (198.51.192.30) by
 CH01EPF000BE947.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 22:54:59 +0000
Received: from localhost.localdomain (172.26.106.200) by
 HPK-MSS-XCH19.digi.com (10.10.8.195) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1748.39; Wed, 9 Dec 2026 16:54:58 -0600
From: Arturo Buzarra <arturo.buzarra@digi.com>
To: <u-boot@lists.u-boot-project.org>
CC: <sughosh.ganu@arm.com>, <kory.maincent@bootlin.com>
Subject: [PATCH 0/2] tools: fwumdata: fix NAND metadata writes
Date: Wed, 9 Dec 2026 23:54:36 +0100
Message-ID: <20261209225438.48744-1-arturo.buzarra@digi.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: HPK-MSS-XCH19.digi.com (10.10.8.195) To
 HPK-MSS-XCH19.digi.com (10.10.8.195)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE947:EE_|LV1PR10MB529446:EE_
X-MS-Office365-Filtering-Correlation-Id: 78923e6c-0169-47d1-13fb-08df564773fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|18002099003|10067099003|261102123227099003|56012099006|261021123027099003|261009223027099003|261021121427099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: JCKxa1Th+4FWWAcaGSpcJ47zFMicLUBXc4e9SnIDiytwYvyTih20FUS+fZULqPDkKFmglVwXrqqmAAxNHdjxtwmnsuFFb0PcU3rmiuELrHtOzdl/cFoJkkkPJJu3hMYQ6y9/CUPG0N11HI771azP1VdovIT7krBTGhOr52FybSkt4V1pQ5PTAsRQSnktm2aZxFJ54Jq5PfvqnuoBOnqIFx+ScYwdsoSLDQ9EbzUjYdHnYmz/IX4lItHszZKYUCfn1i7XF9xd7PCN9eTIpSmNOBQTK6APFwxYT5JSQv4g+hOgtXYJQaHn/2JyGRYXXCDslNzcGo/tEwTQycE81dMMpJx7eiOna5cksoqggqbInXpubKraqaTQUYw9xOUQe+hpEZf1OPP7vTco9F73IYuctY+Hj+K38LSL27eJRsdGfKaxEy1fHxSSYsSd57bRSUg6G5+/5rSaYl1uURt4beDsWnvUVkqKMPTiIu348a+GgV1vdHB9ZdDe0g9Zxs6s+pIoYgSTaR8EgI4O5aj0Sa4FUH7gmPhSKK9nPsYvL9gQyNtV1BuHYWVxGprcYyIUbfKxvtg4VC6oid97cZxUE6pnwNg0oPbPIdWeNKbz/9HRdXrHbL712uSJpAeuahEaqUM4cZ+NcdLzeL/PFGBGtdhTa+YEh1CEHNkgHtfN5vdjT+KhkYV3ToWNVKAR95mP0SlZsFYt1YPe7KpAeBuHz+nXsw==
X-Forefront-Antispam-Report: CIP:198.51.192.30; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:HPK-MSS-XCH19.digi.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261009223027099003)(261021121427099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YZNSBzyH26hjonbP4eu29Nr5UdeiA4Cn33mGmT7LUjYsWP/hW5HNqhj6CP6JaXgavLAXIdnd7mWnBQVy1mzQXZ8ofzv3QsH6nzagtnfPVxnygzwdAw9oGblgmh3gF8hZ8Je2SzPCd8g/kK0uh/UhSMj9wKzWNv20RZjy9r8dhD2zVhSiumlqF2G64RC8pZpvU8LRNyKO+/egkCRUzxTXbCBDaQyhDF+kZki20SWHqI115gaZx66OsRTJCE7fYzrVsQntuxgNHTe4s8d02jpYXXyg2B592XaWCXLuNeo75JPW6NEYHoDNpd05Vc/buwNLG1g6RD8Pvj64Wc8wp8llLbnlTq9PiRTTmbZKQ42Qjx2is1LjPNzOP/kP+3woHjYJUTlplfWYcJXA0X6hEbt3IgV4bKzRekyTNhU1u6L9lMlPGsIVaUcnaWcbXwlPCNsv
X-Exchange-RoutingPolicyChecked: U8jkz5QRVT/er2xLtqh82+HiqSCvdDvmmGwnTMdlGBfunSU9UMJtc0gqYEjff3X+uZlGG/EYhFc+5JhnFri0QejdZ+RdejH+FfBBm1IbBW2GXgHnbGnrUy6s7jYst6Z/cs65oqH2+DJ374eDwVa/szJDx2JC1U5eVFfobzJMX5/ZvNaRR9WaORbwaaa/SmCl8dk31OaIUiAVwm8GJLKp5q9ULbBvMZ6DVdZ4aW9Yza9SEFYDnCyueaz0Day0dek+FAlRvuiP3mN9NlEpn57nEBmh9e4bnWsDbZecTDDg5wU6TSH5GEOlJW4IGwiHe8NVtiYB5QDj4LTD3V5eHOIPpQ==
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:54:59.8248 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78923e6c-0169-47d1-13fb-08df564773fe
X-MS-Exchange-CrossTenant-Id: abb4cdb7-1b7e-483e-a143-7ebfd1184b9e
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=abb4cdb7-1b7e-483e-a143-7ebfd1184b9e; Ip=[198.51.192.30];
 Helo=[HPK-MSS-XCH19.digi.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE947.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR10MB529446
X-OriginatorOrg: digi.com
X-BESS-ID: 1796858873-104956-26970-13118-1
X-BESS-VER: 2019.1_20261207.2037
X-BESS-Apparent-Source-IP: 52.101.53.103
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVmaGlkBGBlDMyCDZMMXAxMjAJM
 UyOc08JdHM0CjFwNzI1MQyNdHSLFmpNhYA/PeTwUAAAAA=
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2,
 rules version 3.2.2.278181 [from 
 cloudscan8-229.us-east-2a.ess.aws.cudaops.com]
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fwumdata can report success after an incomplete write. On raw NAND,
it can also erase the metadata block before issuing a write whose
length the device rejects.

This series rejects short writes and prepares a page-aligned NAND
write before erasing. The logical metadata size and CRC stay the same.

Arturo Buzarra (2):
  tools: fwumdata: Reject short metadata writes
  tools: fwumdata: Align NAND metadata writes to page size

 tools/fwumdata_src/fwumdata.c | 65 +++++++++++++++++++++++++++++------
 1 file changed, 55 insertions(+), 10 deletions(-)


base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
-- 
2.34.1

