Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7513C606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 12:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XISmJ7V/;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OZpaxMyJ;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lKpELdtt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F5C6608AB;
	Tue, 22 Dec 2026 12:18:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f6McEhEAzmHd; Tue, 22 Dec 2026 12:18:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 304FA6085E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797941886;
	b=iQsjCvbmcR7iNt2Ca3JrWqlyDTOXlY6Ry3f4CYZ5r76dlPjHfEaYUWJXux4s00DtR4OR
	 3R+kvduzblWWFIfCZtPka/hb7YbQ3mD/sl1Z1sJb4Nt162r0zMXnPFVb4fuTc0DYrYyjD
	 kyz+LqF1ql+B3Y3eusmXVcBhd5H+gI//JloYXNJP1H+hk6RJf1vT+QsfLiri07H2CCpKG
	 iXET0yvWMRVf3LjJiIPaK2PCDMrUxKJW6KKrmPDtlEzD4fwTw6lYqQl27zXezwxWyUgdx
	 bTp+tvn829uKZZ+bm4IULQp3J7PIDKjbJbfwZYCNUFnPv8Y/VJSiWS6MXVAExsrxpiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797941886;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CV6aiYAHBn1u/QI4zsYrRP1f0xsvBWAMAff3ypw5e7A=;
	b=MoFkYeZ0NavPEUXBQxWe6X+WZiLnLWdzHxeUZVH781J9fJ6eSWCtjdzfAYWTufncOsA0
	 DKZEbkyU/9Ky4zlJqw3ERRlzOuzK8olaoeZE9JbmXyJjJmaCtjrCxhkJsuiZVFbQKcIAX
	 3fYvR52iuoUATq/30aHiDYGuFj0DqJxX0L/MgFh76fYTXI2NhaXA4LfXg7J6vhBbvcsJd
	 yDCODUYMbl0fdjXPsTNskd7wGmkBKLE4RDHaTFv255UEm8xqRuMPC8U6PdP3WnAaAs0X+
	 jJqpkIVQ8S3R+laxqfdhg46gdlkiRRm0lYHEAw1xkrthjjuSoSL0Er+SIPV6ecH+etg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797941886;
	bh=CV6aiYAHBn1u/QI4zsYrRP1f0xsvBWAMAff3ypw5e7A=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XISmJ7V/8Y7tUnGwi90fCn3eibfI6PKIHaqikWAkQdPNmCNnnZsqF27l0u0GhDffc
	 wtTI4dc9uFusXLDAioPOd5S5CTmCj/xG5gyhIj7qa8wbt4bjzjZ64SCsg4XAo3IPc4
	 or5eBHkQUpSrOQoK2Gb1iZMUxibcHWPLy+cHbPVL/CfyHOPJKlilY5/Zbky5A2CP/M
	 Os/K9EeqU+y4hlM0o/VeZEzDy8eLzsZs0kKCLlWj8ynYnIDdaBdpYv3oLWGP4zc4Oz
	 D3EYTWUqIu0inIu/DwZDL5yv1odlsyE9/CqzPV6lNhsJnu84taiuGHKhJ+uBw6m/id
	 f6KwfmrDiCksw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 304FA6085E;
	Tue, 22 Dec 2026 12:18:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AE74C3B1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:18:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A07574013B
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:18:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yW7hK28zkduv for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 12:18:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7CE7740111
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=OZpaxMyJ; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=lKpELdtt
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7CE7740111
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:18:02 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9AeNe3613863; Tue, 22 Dec 2026 06:17:55 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=CV6aiYAHBn1u/QI4zsYrRP1f0xsvBWAMAff3ypw5e
 7A=; b=OZpaxMyJEmrtfiYz0mvZh/pH0WRylV8c65C/OS0Sd4s0VGaYCJ9PhrbVl
 vtqPIRfTiB4fidCgNpeS+Cbmlql+REPqvmf1dSZ7BfuNfrCrYbns9nL9HcmME6n6
 4c038YC58zFORNW15Smt374+mPX/+lzZLuHiX5pKwt4adow96TZAOyP5ebD9nqYk
 5fLb3CI94VB/iWkeAaDFMsCCAX+TFzWYb7eYTzv1Wq7SSM0aCg5rPMMDEEBnYHK5
 qK+sq9fpCFLxhDi8OM1vpiE10+F5x8CyjrFHBrEwIWo9eRyCM6nQsuXIWbnIEFml
 xM7J9XkgiL/K8nQi8rT4ur9G6gkbA==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11012041.outbound.protection.outlook.com
 [40.107.200.41])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7s6ns-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 06:17:55 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CV6aiYAHBn1u/QI4zsYrRP1f0xsvBWAMAff3ypw5e7A=;
 b=lKpELdttqdIZ2LOw9TkrkFvHlQLy1dsaCXW25win9Ww4vNQEb8256IWW40S/ATtcgfz+UNH0tmH88vKSICXHHoD8hrsPDwbpSmVC1V9n8WRrcNAegFkfKZ7DOUw5k7mcmNF1eA9VC5oyhMPOfw6RDk1jFHi6vVSAUENA44BBOTg=
Received: from CH0PR03CA0302.namprd03.prod.outlook.com (2603:10b6:610:118::24)
 by BN0PR10MB4936.namprd10.prod.outlook.com (2603:10b6:408:123::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 12:17:52 +0000
Received: from LV8PEPF00000059.namprd02.prod.outlook.com
 (2603:10b6:610:118:cafe::33) by CH0PR03CA0302.outlook.office365.com
 (2603:10b6:610:118::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 12:17:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 LV8PEPF00000059.mail.protection.outlook.com (10.167.245.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 12:17:50 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:17:09 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:17:08 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 06:17:08 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMCGqT43055956;
 Tue, 22 Dec 2026 06:17:05 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <michal.simek@amd.com>, <james.hilliard1@gmail.com>,
 <neil.armstrong@linaro.org>, <quentin.schulz@cherry.de>,
 <marek.vasut+renesas@mailbox.org>, <visitorckw@gmail.com>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH 3/3] doc: dfu_pci: Add documentation for DFU over PCI at
 U-Boot proper
Date: Tue, 22 Dec 2026 17:46:51 +0530
Message-ID: <20261222121651.2364425-4-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222121651.2364425-1-a-garg7@ti.com>
References: <20261222121651.2364425-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000059:EE_|BN0PR10MB4936:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c2ff711-2955-421e-8215-08df60259934
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|7416014|22082099003|18002099003|261102123227099003|10067099003|261022105027099003|261022115727099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: MRPcWdRTQ0tkj8PW1O7DcjgWdE6A0FoPJHZvyhS3FoqiE5Iypyc5rEv26WcP6DY6mssk7bJfKgRBMKdoUsvS5jyhLPBHBUWYatwtPIYQwTUA9fljXwoUtAzHvKTYWxisn+kfKDSm/t/DSKLp76whf17bR/D2XFJ53tyDAFmbjfPbRt6pjwDeVxYailIC2WGSGUA2pdVW62QW9GkAdlOSnU9jdYSLH6XRrBa8LKYaytt85jQ5+rHTGFs6vOi1jcudFWr92f/qOZF0vapo7gXU3zgoni/smr3iUs0QFhwWwm8m4YdSnNx8nFrbpdMtr6FHbqmgd2ID2c3Z435czEl6qtQAepf9LuwaphNuKHa74Bqy3RBQwj7403e+WFY5WyHxvEwFwubujHQAKuvoxyxHGg8WHRCY+/d9wn+XbwF//X1KF0PaUdCwUYoYW4007Xziv8NOFqFeqUjqU8DjN7iPNi75wDS0hpOoWwIDWkROzD60bXFhPBlO5I1TRQrXv21SB1KiWH4XLkgHZFLqyWE8RKmFFn9MQLbJYwHu4QiDqjhBiH6Y6jb/lukqNhxvle3BpjaJAbWroEeEqUtrS2IuyyG6DmwrgyW4i/zQLW0SKA3KxT09zRiUZlA5wiuChgL3QJR6kC96/C83qPg3Wc+gkeS8MN5rUarQ7oH++rU+lG+zveGIc9/c54Lxem64X55zknd8lGzq+ZbpAJfC5LdV7Q==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(7416014)(22082099003)(18002099003)(261102123227099003)(10067099003)(261022105027099003)(261022115727099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CGTQeJl97GzvI5ZPyqeaCBRuszvxVCecr150SCeXE7yZhBfCI3nDSYBpHIbSaTy2tmVOzemjxayx5Oy8/4RJ28dLEzMe5HM28vpseLnym5cGnPNglRRn8rjV5tD1k4BNSmy9hatJr+uNmsANTB12Msqqv/KtjD/E+0WN5SFKlWLiaB3bwm9YLIGRF8IFgPf0HbEJ98c4U1ANKehBKXAS0wTkCnX825FjyRwYrXi1IJ4/HO9KjcNUq6kih+zDhSWxbpl6g2J3vxGF4QtG6hw5AfqKjoz1cvBE2Mr1l7BIP2bZsb8+/7eCRE9N1N3lHxoo9GqMMxY5+OhF3pZUBfglaXltDUrrYgO8Wn+eHPQeZmcKMddTWSITU/vz1mLWvu85pIbQohEwFAt7FSHOibDNf1WFwo1kWYV/5PkQZhYIEIxtpIZSTfrxY/CTJ19516nu
X-Exchange-RoutingPolicyChecked: QDzNWU236FDM5lhoQKox1f1VZe8Zk6P2mr1oToV19xACpdPCIWSuhiuMiXtE4u8D6sjK7ro58l0zBfkz3XViq7gGIPiquY93mdjh+bxkFBR7Gx+BgwcoJAlLWe+z+qtVBMbVtpEVeViAwcz8oClPTSbLNT18qtC5cUQ2RKD4SPs6R6m/ZE1oYLLpJbQ5aw63RYqcMOkuqfe2BvIJAKtFav4QobdTH6C2JSSDi1zios+JmeTdD5EjvEoGrjnMRGgIYQGnZMDSsJnlnnG0/Kk3ks+FrxOC2TfXat0mOip3xN9XdP+ZFavz/rvAgViL3TTaH4X4tBp/ns9wJhz5SuOW8Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:17:50.9130 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c2ff711-2955-421e-8215-08df60259934
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000059.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4936
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX4vsSqFXvsP59
 bU7wKhTbPVugpvz/XHe+0gVGtFOUMo07vT/1r7IiLR9QQSdDAOmJwTUnTVI4uBSvotHU1BFgW78
 ezOnWXaEnavIB3sbkIYcBHmMRY66ljMAfEHUl2J42mm1JgPUc48AM3Tlff1KBBGD81j+63EKYCo
 4FcBtv6yh49iA9CgJ4mfKmo0XzSnUxwdBMM3tlVx2E1J1CfYQYn+x0aKMoBc18q02AerVsByR0O
 OOx8EJQdXsV99JnoMrWXw5Ne8YieDhB9IuTB7h44YCbXDzeMZ6tu9ahmCWfuw2GjdHRYC/8F67P
 sdBWHfg2djGAzWOvfbJH0ubR8hPNTf8WQFn6oxihdlgXyrEy50bKFw0DeWW1UCVJykOUQs/kOCy
 Mf4h5VYFETpCEV7zQzb8QLjbRN0S+UuPgXq1mu0pp+xEPfuIhn0sjD7gzCcMdtCpKKV3Q7BjylY
 HUp7tit8vXSSnAnMdCQ==
X-Proofpoint-ORIG-GUID: Ms83C5IlsOGjzNBsgNUfC1v8RpbWgev7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX7KBcTliomLTG
 mD8yc4teD4MhTMDvQlDQ9nS0Dll8j7+kAnrslrwrCZ2MGL4sGOm2jnHGp2R6BBCUKBZ3hb/wJx2
 m6gaUmi6rXH9P6Oh5AwIfg2SMc7oL+o=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2a6a73 cx=c_pps
 a=kwEYnkRUmkAH8qI+i8sEWA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=9Zfn5J9facCZWg1qnVUA:9
X-Proofpoint-GUID: Ms83C5IlsOGjzNBsgNUfC1v8RpbWgev7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220032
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

Add documentation for DFU command extension to support DFU over PCI.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 doc/usage/dfu.rst     |   1 +
 doc/usage/dfu_pci.rst | 240 ++++++++++++++++++++++++++++++++++++++++++
 doc/usage/index.rst   |   1 +
 3 files changed, 242 insertions(+)
 create mode 100644 doc/usage/dfu_pci.rst

diff --git a/doc/usage/dfu.rst b/doc/usage/dfu.rst
index 987f287b483e..96a47c42309e 100644
--- a/doc/usage/dfu.rst
+++ b/doc/usage/dfu.rst
@@ -31,6 +31,7 @@ Today the supported DFU backends are:
 
 These DFU backends are also used by
 
+- DFU over PCI (see :doc:`dfu_pci`)
 - the dfutftp (see README.dfutftp)
 - the thordown command (cmd/thordown.c and gadget/f_thor.c)
 
diff --git a/doc/usage/dfu_pci.rst b/doc/usage/dfu_pci.rst
new file mode 100644
index 000000000000..04ac401f9354
--- /dev/null
+++ b/doc/usage/dfu_pci.rst
@@ -0,0 +1,240 @@
+.. SPDX-License-Identifier: GPL-2.0-only OR MIT
+.. sectionauthor:: Aksh Garg <a-garg7@ti.com>
+
+DFU over PCI
+============
+
+Overview
+--------
+
+Traditionally, DFU operates over USB (see :doc:`dfu`), where a device enters
+DFU mode and allows a host to upload firmware images via the USB interface.
+The same DFU framework is extended to operate over PCI, allowing a host
+(Root Complex) to upload the firmware images over PCI.
+
+The target device, whose firmware images need to be updated, acts as a PCI
+endpoint, exposing a BAR window. The connected host writes images directly
+into that window and signals completion with a magic word. Any alternate
+defined in *dfu_alt_info* can be transferred to the configured backend
+(eMMC, NAND, RAM, etc.) using DFU over PCI, which uses the existing DFU
+entity framework at the backend.
+
+For each image transfer, the host writes the following fields into the BAR
+window:
+
+.. code-block:: none
+
+   BAR + 0                   image data
+   BAR + bar_size - 72       alternate name
+   BAR + bar_size - 8        image size in bytes
+   BAR + bar_size - 4        magic word
+
+Endpoint Configuration
+----------------------
+
+The following configuration options must be set in the target's U-Boot configuration:
+
+- ``CONFIG_PCI_DFU``: Enables DFU over PCI
+- ``CONFIG_PCI_DFU_VENDOR_ID``: PCI vendor ID advertised by the endpoint
+- ``CONFIG_PCI_DFU_DEVICE_ID``: PCI device ID advertised by the endpoint
+- ``CONFIG_PCI_DFU_MAGIC_WORD``: Magic word written by Root Complex to signal image transfer completion
+- ``CONFIG_PCI_DFU_SPL_LOAD_FIT_ADDRESS``: Physical address of the PCI DFU staging buffer
+- ``CONFIG_PCI_DFU_BAR_SIZE``: Size of the PCI BAR for DFU image download
+
+U-Boot command
+--------------
+
+The `dfu` command is extended with a `pci` transport keyword:
+
+.. code-block:: none
+
+   dfu pci <PCI_controller> [<interface> <dev>] [<timeout>] [list]
+
+where
+
+PCI_controller
+   Index of the PCI endpoint controller.
+
+interface
+   Storage backend.
+
+dev
+   Device number for the chosen interface.
+
+timeout
+   Inactivity timeout in seconds (requires CONFIG_DFU_TIMEOUT).
+
+list
+   Print the available alternates from *dfu_alt_info*.
+
+The same *dfu_alt_info* format, and storage backends documented in :doc:`dfu`
+apply unchanged. `dfu` command is extended with a `pci` transport keyword.
+The usage on the command on target device is otherwise identical to the USB
+transport.
+
+Sample Host Application
+-----------------------
+
+The following C program can be used on the host to transfer the images:
+
+.. code-block:: c
+
+   /*
+    * pcie_dfu_util.c - Host-side utility to send firmware images to a
+    * U-Boot DFU endpoint over PCI.
+    *
+    * Usage:
+    *   pcie_dfu_util <bar_address> <alt_name> <image_file>
+    *
+    *   bar_address - The base address of the BAR to which the image will be transferred.
+    *   alt_name    - DFU alternate name matching an entry in "dfu_alt_info" on the target.
+    *   image_file  - Path to the image file to send.
+    */
+
+   #include <stdio.h>
+   #include <stdlib.h>
+   #include <stdint.h>
+   #include <string.h>
+   #include <fcntl.h>
+   #include <unistd.h>
+   #include <sys/mman.h>
+
+   #define MAP_SIZE        0x400000
+
+   #define ALT_NAME_SIZE   64
+   #define IMAGE_SIZE_LEN   4
+   #define MAGIC_WORD_SIZE  4
+   #define CTRL_SIZE       (ALT_NAME_SIZE + IMAGE_SIZE_LEN + MAGIC_WORD_SIZE)
+
+   #define PCI_DFU_MAGIC_WORD  0xdeadbeef
+
+   int main(int argc, char *argv[])
+   {
+      unsigned long bar_address;
+      const char *alt_name, *image_file;
+      volatile uint32_t *magic_word_ptr;
+      uint32_t *image_size_ptr;
+      volatile char *alt_name_buf;
+      void *bar_map_base;
+      unsigned char *image_mem;
+      long file_size;
+      FILE *fptr;
+      int fd_mem;
+      long i;
+
+      if (argc != 4) {
+         printf("Usage: %s <bar_address> <alt_name> <image_file>\n", argv[0]);
+         return 0;
+      }
+
+      bar_address = strtoul(argv[1], NULL, 16);
+      alt_name = argv[2];
+      image_file = argv[3];
+
+      printf("BAR Address: 0x%lx\n", bar_address);
+      printf("Alt Name: %s\n", alt_name);
+      printf("Image File: %s\n", image_file);
+
+      if (strlen(alt_name) >= ALT_NAME_SIZE) {
+         printf("alt_name too long (max %d chars)\n", ALT_NAME_SIZE - 1);
+         return -1;
+      }
+
+      fd_mem = open("/dev/mem", O_RDWR | O_SYNC);
+      if (fd_mem == -1) {
+         printf("failed to open /dev/mem\n");
+         return -1;
+      }
+
+      bar_map_base = mmap(0, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED,
+                          fd_mem, bar_address);
+      if (bar_map_base == (void *)-1) {
+         printf("failed to map BAR\n");
+         return -1;
+      }
+
+      fptr = fopen(image_file, "rb");
+      if (!fptr) {
+         printf("failed to read image file");
+         return -1;
+      }
+
+      fseek(fptr, 0, SEEK_END);
+      file_size = ftell(fptr);
+      rewind(fptr);
+
+      if (file_size > MAP_SIZE - CTRL_SIZE) {
+         printf("error: image size %ld exceeds max allowed %ld bytes\n",
+                file_size, (long)(MAP_SIZE - CTRL_SIZE));
+         return -1;
+      }
+
+      image_mem = (unsigned char *)malloc(file_size);
+      if (!image_mem) {
+         printf("failed to allocate memory for image\n");
+         return -1;
+      }
+
+      if (fread(image_mem, 1, file_size, fptr) != file_size) {
+         printf("failed to read image file into memory\n");
+         return -1;
+      }
+
+      alt_name_buf   = (volatile char *)bar_map_base + MAP_SIZE - CTRL_SIZE;
+      image_size_ptr = (uint32_t *)((char *)bar_map_base + MAP_SIZE -
+                                    IMAGE_SIZE_LEN - MAGIC_WORD_SIZE);
+      magic_word_ptr = (volatile uint32_t *)((char *)bar_map_base +
+                                             MAP_SIZE - MAGIC_WORD_SIZE);
+
+      printf("Waiting for endpoint to be ready...\n");
+      while (*magic_word_ptr != 0);
+
+      for (i = 0; i < file_size; i++)
+         *((char *)bar_map_base + i) = image_mem[i];
+
+      for (i = 0; alt_name[i] && i < ALT_NAME_SIZE - 1; i++)
+         alt_name_buf[i] = alt_name[i];
+
+      *image_size_ptr = (uint32_t)file_size;
+      *magic_word_ptr = PCI_DFU_MAGIC_WORD;
+
+      printf("Transferred %s (%ld bytes) as alt '%s' to endpoint\n",
+             image_file, file_size, alt_name);
+
+      return 0;
+   }
+
+This application copies the image to the endpoint's BAR memory region and
+writes the necessary control words to signal image transfer completion.
+
+Example
+-------
+
+This example shows how to use DFU over PCI to flash bootloaders to SD/MMC
+on the target (TI J784S4 EVM):
+
+.. code-block:: none
+
+   => mmc dev 0
+   => mmc dev 1
+   => mmc list
+   => setenv dfu_alt_info "tiboot3.bin fat 1 1; tispl.bin fat 1 1; u-boot.img fat 1 1"
+   => dfu pci 0 mmc 1
+
+Follow the below steps on the host to transfer the images to the target:
+
+.. code-block:: bash
+
+   # Enumerate the endpoint
+   echo 1 > /sys/bus/pci/devices/0000:00:00.0/rescan
+
+   # Enable memory access on the endpoint
+   setpci -s 0000:01:00.0 COMMAND=0x02
+
+   # Retrieve the BAR address of the endpoint
+   bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
+
+   # Transfer each image
+   sudo ./pcie_dfu_util $bar_address tiboot3.bin tiboot3.bin
+   sudo ./pcie_dfu_util $bar_address tispl.bin tispl.bin
+   sudo ./pcie_dfu_util $bar_address u-boot.img u-boot.img
diff --git a/doc/usage/index.rst b/doc/usage/index.rst
index 6d7ca6b9aec6..78a261da8fd5 100644
--- a/doc/usage/index.rst
+++ b/doc/usage/index.rst
@@ -7,6 +7,7 @@ Use U-Boot
    spl_boot
    blkmap
    dfu
+   dfu_pci
    environment
    fdt_overlays
    fit/index
-- 
2.34.1

