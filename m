Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB65606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 04:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cdwfaHiQ;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=p+wMEqcY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E7C2402C0;
	Wed, 16 Dec 2026 04:03:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EfOkq-lpZf3M; Wed, 16 Dec 2026 04:03:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C153D40323
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797393788;
	b=pRqYWZ+YcbNNpPPVfpdiVa3mDhwbd2jVIw/jbKg+yGN8X7g15OpJoVP6OEqaDlS6Jf7f
	 TV0oV9HW3VAXtqI7d0bYv5ENpXmwrRTFAHNm0pzWRlB1xPvAUyTgHktDr6m23Mb2wtoip
	 bKc+e7sHTeqNAiW63yYbGgWTnFO6/fS09MwFbnc8Vw1Xcmq1RhiHJB2QDzlkOQN6Hk6LQ
	 zEmyAWZS/xleqz/gL7dOrrRe0YDa1CBrXEPAT1KP97BVInwyEw1hXykb3qP1hgG4LWJ5Z
	 O2M84kV93x36e8pRsuVacKNQPdKs4+V+7wYDpuh4x/SSx8WAcuXiLVkoTtNGMbW0crg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797393788;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=YjjUhb7iVLIRvEjZJocWfF3aFsnRV06Qs2NAHBbJcGQ=;
	b=bGJ2z1y2S/5eiFadUM8+F7G1bQkD6gnZiHR/N4N/EdAsQ3bx36KsTxb+atwEQN82TPmg
	 yKgXTxAoc/UffrWYZLjB/AvCqHLjCTovP9cAzc6JXA0oyKCPbiQY96KaQCnVCMTeIfC6V
	 LlecW2O/Z7U6y/AnVskrlAPs+9dXW+MaJkzDd9rPr3wPr5ap+sZ9z7XwLqxGTLTRZM3cN
	 P8LfRMVSR8hZwq/K1LcLDGMvzKAhEmsDdfw/0zGLnlztqhAUb3f63rEvklJfAElB1lfpO
	 F+82x21ITge806MncqStItEQD2ASrVuA0lojVgi1ALAtyt23J7LFYF1FmVg7iQV133Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797393788;
	bh=YjjUhb7iVLIRvEjZJocWfF3aFsnRV06Qs2NAHBbJcGQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cdwfaHiQkiLRtz6Ok6o39SExjgM0OkKcplDzexCBfytgSOFWPlm63g8Gd7BqFTTLf
	 QcgZ9soRXXLetxVCx1OkpN0gcX4JcSq5x3SXHR40FRLp71m+Nd8qaeTNn9Ai9Nt/Vi
	 oSImHBuNgX96MNibGZh2BWbO+iIDt5DyT1/Wm1DdB93YQ6KbIiytT3B00ZfYwjfzJ8
	 Hp65uS+tjjjlcmwr2hZmSaIlBNdvOP1Wv0/nsvHxwato8UtEfaYpleFzjzeis9+S06
	 r5bDFQ+eiQa0lkJzggoHknYrZOzXmnwDpO85cutX1CDPTPBvO6TJDYLvcqwVx3eVx/
	 GXmJYmyHFEwTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C153D40323;
	Wed, 16 Dec 2026 04:03:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B450105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:03:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 810FC80F6A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:03:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8lBBwAYzXqij for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 04:03:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0751880F66
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c10c::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c10c::1;
 helo=sa9pr02cu001.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=p+wMEqcY
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazlp170130001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10c::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0751880F66
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YjjUhb7iVLIRvEjZJocWfF3aFsnRV06Qs2NAHBbJcGQ=;
 b=p+wMEqcYU7fRo1XdAULNS9BgY0I8xqKZl7IxvDy6TwC31+j4yMIkJRSA5IiBuxs9fkPk+yZDv3aPw8ukDfJUIHFl5WVTnAuihJX3HP0EO61ynI1vLmbjPD2wf1eurCSPnlxy5xxRaXJ8j/PUx+4aId8FmYTO7D0p8w3MrbA+FoImNYuXZeWe0QLxewZvB/xlvO4uAvPRwC4eFmsPqOW5/5jcOyXcodlCaK+9ue0R+w5UlvaxOBzdP/zFkod+w0XlcbcGdS2QwzB7eoTP89wmV83revBdSzK3fGG9Kv/TYQRLGChqWbhDGnahCxP2EzHpP6kbIUIvROVQ5Co66dHs1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by PH0PR03MB6367.namprd03.prod.outlook.com (2603:10b6:510:a9::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 04:03:00 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 04:03:00 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Bitao Dai <btdai@terasic.com.cn>, Shi Lin Teoh <shi.lin.teoh@altera.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH] MAINTAINERS: de25-nano: add myself as maintainer
Date: Wed, 16 Dec 2026 12:02:50 +0800
Message-Id: <20261216040250.2284041-1-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.32.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2PR07CA0016.namprd07.prod.outlook.com
 (2603:10b6:a03:505::16) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|PH0PR03MB6367:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ff3f795-7f30-42e4-9508-08df5b297933
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261022105027099003|261026140227099003|261021121427099003|18002099003|55112099003|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 82JDsBAHz3+ePRGMW4/L5tbmnkRWQaILyH3BbQiIMSDOoSWMA26yHba7/nJhMnqSeNW+wj+/B6o9F0cw+/QuTF71ACd0aMS1kZ+SqB5kHtIj4QMjjdjkiCQsFAoleP1Kaq2P0aL+mef8x7xRGm+MdMPaE7TNFJoNBfnK6P550ecKdiJ5Eww/FIszKVZ/pD2jJor97nHqy3UlQ9E/xyu1s26OSviCwYFrGKmNGoCf3TVJbOearcjm6P2iVhN74nzNCpzE5VpMJY/llvhkZUBflAJJ39ZsTKOJrqC4xCRBi+I5EwlN9fuyczfr3CBazxCb/dHO93g+T618QStDXKfn1UyhUukFc7JzRhpdWArLXpQBwpLoZvkv8GZzQM8btzo9jZUHya4PZd8dWyLdgkoiAY6miuJeKLi1elP1NHxZSQCtkHrVr8oe3k8KnY/7rDsNaS1i/Jv8oSAuZK7dmNAMxDN/wfF/lxOvi348d8owdDuvx3MXvoiOrIyqQLmdqY4CN/RdSYJN/0yS8RviYrbTHuKJt5/gaZkyqHxaU54g/5JWmFnv+01m9LBdfiasmxCRxNGt4h5Sohh6kDcEZA4Erycydn6V58aFXV83iDm2p1GKvMx7yshBMU2pFcNWMbIDJ/Xpb2/jC6NZyhIgUV+SYMoH1PdxCoKbpxb7ZqNFmt8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261022105027099003)(261026140227099003)(261021121427099003)(18002099003)(55112099003)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?L58nWo4I+lImwQBN5ulUPx4cehAPZkbGzaRmVnZPFz1yuwxuFE1igh1bkexd?=
 =?us-ascii?Q?1QKJ2YH1ssCNX0HoaTUKapwPj7mZ+efpIvV9y/8tJBZf5rtqO+bbn5uebt72?=
 =?us-ascii?Q?BV7KEzS7bK8sitNGmAcbDlU5s42KrW02z+iC3Y7T5YmaMy5oDrBJEMDMv67c?=
 =?us-ascii?Q?2Vy3xwGP2J7wipDPHCSpuGGS7MJ7L+eHhMYpkRg8104Jq/ne63I3VF4z7ww2?=
 =?us-ascii?Q?Nbep4jcsUTezuT17flhBt4k3HF+qphmKAilPaEI6wvN0KW8MOsCRuoNY1gUE?=
 =?us-ascii?Q?WuDWNMY2i8K2o9nwNoWwbXyXrQOkCZrNIJb9+O/U5gJ7DCoshwCIfjl0Hq1U?=
 =?us-ascii?Q?3O/blp9Ym3kn+46MCU2kV6gwR4sJv1Fjj3WYSWMb2Ogwb5ns1pc8kPTL7m1h?=
 =?us-ascii?Q?xdXXEJU7RjKpjlYDU3A6I+TIz8Km89pJ+qWNcDp4kOCUZA63QdhpF+sgV0Zg?=
 =?us-ascii?Q?xdYPO0ABbO4Wfl9Ragws6pDJA3KP3K+7IMLJx6pGBfFwFHaQPd99icPixAv0?=
 =?us-ascii?Q?nPTqtepEe3IaGfiu+zGtXVjcrRNSN6fWDv0DG+PBKUOc0/bssFYVehUUIhDV?=
 =?us-ascii?Q?njRc65n82ZU3NBmrATRrbKCWSNqcSjbZm+Y1K/z0/61mwMxDxFAmfe4fOpKe?=
 =?us-ascii?Q?TLyj+WY+ZeOSzKT/Jsud5KO+OJka9axkItW+RVdKr7BdfhYdPjswREFDYaAB?=
 =?us-ascii?Q?4O1UDS7Z5vNccQjkqe/b2NRLdx/7muDS6aXYZSSaIV+XqHEK28uGAU3E2J2c?=
 =?us-ascii?Q?4x1tD+WE1k+KCiSB9/s7ZhPFqD+6RsyzUfGOuike6KY6yv+Zl0xVqVYC+Rk8?=
 =?us-ascii?Q?/+QoNmaenaKSX+u+L6eYGX/jkV29LZIdXs5trhDmLYrN9NtZnEDlk9B0G+7e?=
 =?us-ascii?Q?gNn+jeyVBoeY2F0bslkVmgvYWUvqyknX/GtOXtPXZTFeNlNKmjRiwivr1eeE?=
 =?us-ascii?Q?41cUXOpBUt8/MlcUIQmBkLAvVxurWORAQ0G/PMt36qHMpFAzwP5cq2cg+oQb?=
 =?us-ascii?Q?iwDCM1F88WaiNaG/gwLzBBSqk0nLKxvUzpvwSnnHU4f9paj1s9tjDWaXVaVx?=
 =?us-ascii?Q?I8+eLaxyLlEi8zjctTFiSWoXDyrZON1/p75dkAVXQKzh0fjzYxgfULIcvsoi?=
 =?us-ascii?Q?jWAM42hC3ikXM06XEorJKdLCCOPuy8n9OdnjxyCQs8brzw0z0s3XAHnxlBb4?=
 =?us-ascii?Q?AmBcjYBaoJijCBuKAbEH5qPPTYnYVEFQMQvhKlimj+BZN4ALbY+VL6uTknRu?=
 =?us-ascii?Q?zLhqjkFhsw0z/bq+MzSrnR34dD4h83q19X66EbGIci29oka7lsdbqTbsEGn9?=
 =?us-ascii?Q?7g+4vvJI40FYsts+icdPBZmMP99G3cZETijc3jkZL67ICbyQIYxi6AUfiCiC?=
 =?us-ascii?Q?pYUG3uNJHqMTsP6XCARBWcCoYkjm8Ho9yJgOwmhwgbF2mdzRmMM5lHQAv7yn?=
 =?us-ascii?Q?WAovGEWiR+CcfyxTBP9yb+dbcKffv3tUEUI3GvlIPcuIFbjk2vEVno5ZIfIj?=
 =?us-ascii?Q?NKYhJSvs3T7H4uMQM1/GAtUq2F88kjpUSzB2cZtA5xh7SoGekWlX0Kedguww?=
 =?us-ascii?Q?0S65BJgmboHmfxB0KFxrS9p+LTZz7/ci6cPmWwMXCPdMkqK9rww/q/hh3QpG?=
 =?us-ascii?Q?OMWHpmLNU2VBaNYH/fNZ3L7TJGOgvGDFxkv8bMwCgnvDlJB5D+N8RJt2qChn?=
 =?us-ascii?Q?rnRV5dUV7XyfwgOCInuUoID4bgBneZn1cB99c1DxgPFO1fSryXzNz0ZutAcx?=
 =?us-ascii?Q?J7Q7rJthQ8OKU+CigXGbIIY4wpdJ21ADQ54q25pNpxpbmjzQj05x?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ff3f795-7f30-42e4-9508-08df5b297933
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:03:00.0845 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FYnehB7C+6+man0NH/0FkAbXT8ghZcwg7n6u469YyOTKSpNTsdxhPO0sPMgv+GyJVPnX2FZSdyl/isLjZFqBrCj+MVD7YlHQnS332nEkck8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB6367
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Add a MAINTAINERS entry for the Terasic DE25-Nano board, covering
the board directory, device trees, and defconfig.

Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
---
 board/terasic/de25-nano/MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 board/terasic/de25-nano/MAINTAINERS

diff --git a/board/terasic/de25-nano/MAINTAINERS b/board/terasic/de25-nano/MAINTAINERS
new file mode 100644
index 00000000000..5886234dfff
--- /dev/null
+++ b/board/terasic/de25-nano/MAINTAINERS
@@ -0,0 +1,7 @@
+DE25-NANO BOARD
+M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
+S:	Maintained
+F:	board/terasic/de25-nano/
+F:	arch/arm/dts/socfpga_agilex5_de25_nano.dts
+F:	arch/arm/dts/socfpga_agilex5_de25_nano-u-boot.dtsi
+F:	configs/socfpga_agilex5_de25_nano_defconfig
-- 
2.47.3

