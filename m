Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C96606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 05:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ONZurabV;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=sijKmryD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D13380D3D;
	Tue, 15 Dec 2026 05:38:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1rAKLVIaY-dP; Tue, 15 Dec 2026 05:38:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9584D80D2C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797313121;
	b=KsKu68jt+HZMHbtJyxinyB7owLjSsiCqW/Zt6AleBwvTP7B3FY+wS8imTxfliB2/8kM1
	 FBE68FTj6Thk/Ni+Soz5DJGxEJJBW4A8MMdJSnPN5fraIt76/++KmjQvyUG+REK0N+2W5
	 uoFp5n9FpCWeWIPMY7PmCpct1nzB0wYkZJJKtTyEzLv9VvmR56gIKjJkccmH671KXbcOv
	 n2BMXMgd8AfG5FmZ5oIgAFhaDrRh0IPyF2R2VFyVXVMdm92X+6QHr94GxB+yZsLDxkVLN
	 zvkISTmjkteUfumcYk74PShn6idaA+3RfLiWG/woMKV/W9KRiWMyK8RcQkLMuy3/Hng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797313121;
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
	bh=7UO2S3rbOU+iCK+Rg2oYqNh7OnHgr3EraZMPuQRdX1U=;
	b=aPPIbMvPhbNAj/nz0OPvL53lk3oOr9wq065EAg5HKESVub/4CD2/9JeLBW4R0okiLiYi
	 8FPOz5Ve8+KKwepZa0h3tRK9e3v+WPOZ1Jfm5bbrT6hGtst852GNJqdDpfO5bebgf3vBc
	 hMpObgZ8WynxrJoeUsn5ZozFEa2zM8umNwXPptxLs2gkvB7ePBl/L3GjzMxVaCODwI8h4
	 jXOhPQbLU7qgI3oCET0ZS321WU/NqSE52e4dCe6TEC8yGhmC6OsQI/kkKysB7VEmArSk2
	 vlpc9Jgxybil9l0b/ed80O3NPogq+M3IY+lLtArLv8cSF5uaFyNIUTlLRzba8iJuJFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797313121;
	bh=7UO2S3rbOU+iCK+Rg2oYqNh7OnHgr3EraZMPuQRdX1U=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ONZurabVa0sXCGlosP3mkT8NdzD14GTx9+vQQ4q+AVVCHv/McHXtqV2lUmrcY3s4m
	 cVRTX93yUC1CK1ihyvptiKZ7Jnx3uHgjpWN4b4ayHiRoiizd44fhr74K+gwyE3Tbfq
	 kQls72pGjDwb9Kyie2lAzJzdbOTvjCh8y9BXhYheLxxzMgyfu6qa64Ca/Z33VepaDe
	 USga8osa8khR5lttl0s6qkD2cLoza1JtNpsv/cQ3lR6ynXORzpPBGGzEEJN0gXQJec
	 nO0HSmRy13aefA3B6XDzJXbWU5tV+RXYF8sWQ2TNdtuP3wkPXZsWDYjSUGDjiR9Wc7
	 CBmPDuuzzWu1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9584D80D2C;
	Tue, 15 Dec 2026 05:38:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 522981E3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:38:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 38869606D0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:38:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZHQh1KY4I52C for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 05:38:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6CC0660649
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c10d::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c10d::3;
 helo=sn4pr0501cu005.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=sijKmryD
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10d::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6CC0660649
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7UO2S3rbOU+iCK+Rg2oYqNh7OnHgr3EraZMPuQRdX1U=;
 b=sijKmryDzSbdvvGik1Oh63Iw3lwnQdKu5SKXtQuBwYlVfx4ZUDkaa00FyLob3Cf56hFFztODYLCnAQTaOgqa20LqmfHnjs8KeCjn3WzaxtRhueCbehc4Cv+oUAJr/X/UWLjwIkRyrrm8udF8cv56Naoa2+raS8vj3gGxdHmCManU88IwAstQl6ng1vCLVgiOrkb4uP/YOXoJxQiKdr/okaOZ6Rqd4z14RCbfA+5Xa0ngtY311kcebQEMItKyRLB066WifU+A49Xsca+7Yap1O3jgt/6xSW06ljcZ5VwNeewc3Av0VOOixN8r0MHg2SRqMnT3ElZ+RHfyvX2gioYSlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by SAWPR03MB989596.namprd03.prod.outlook.com (2603:10b6:806:55b::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 05:38:34 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 05:38:34 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Dinh Nguyen <dinguyen@kernel.org>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH v2 0/2] MAINTAINERS: update Stratix10 SoCDK maintainers
Date: Tue, 15 Dec 2026 13:38:22 +0800
Message-Id: <20261215053824.1814645-1-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.32.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0210.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::35) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|SAWPR03MB989596:EE_
X-MS-Office365-Filtering-Correlation-Id: 99f101ab-337f-4cb8-c22b-08df5a6da8ca
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|55112099003|10067099003|261026121527099003|261009223027099003|261102123227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: nvgTRtrQ3p3du0L7sT5SyjuticcoI5xamUNtZ/8bvB8gpg48kZhE/GkkhIO1J0JnAkKfxsH3C3k1j5KYWjm8xniMYi3JF3GnC61/xnCckwPcbZ+Oa7bu56CNNX/L8XjY2Mu95WbiIBHE5B2Kp+5Hgwow26DRCZykAbMEQxK1RAINu2uj+fKQIWSiKzgmmRtkTSAqutPyzlb0Kg+iBpYcxkZaBbviXkIPSoQTfP+JBcJUeRQtLCpnWl4qEoT+aW1jf7OXL0rOapakUOGg/80zlYDzpDZwL/FQb/SeuL2RRBaqV7eZVeVHmm5hkgKrG01NdGxFrWe3JZZ8YJEu0GVDL1Ssqmrjt96Mhk2rK61lrgg19jvn0AlTQqU5WBNn9jpR3zmDPLERXF5pNahuXj6rA87NgiBA9e7wtwkSCI3E4bTDdYz0KJMC7fpuJ/s6ZKdNZjk+hhtYNqdNzKMZsxhr07MdYB1YS/oD9QMe+poLzh9tZffNuEgX4GPin3zqHTzNyxd1k7J4Qy+Cjjxzn5S8kkzWi6CxV3DuHuG0rK/xdgee3z0TwUKIdiNtMTyFq8LpDg1w8c0SISQlIjQbJBPPMhrUHU0xbPNv1cGjm9rhI7hKlYxbljUwQFfEfhcxJEuU
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(55112099003)(10067099003)(261026121527099003)(261009223027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?colKiO2cupX/cFAkOrECXOVeOd0tL6GH6vJ23Iat7b44YBcqAmal51fCMbM9?=
 =?us-ascii?Q?Ren0pWs6dCYT5EDfgLYOEZmcenXf7BkAyMbJLFv9VKY+4YflIyePlnabaO46?=
 =?us-ascii?Q?iwIbXt+b2QXfzR8duA+EmxxPmtRYL317UVt3lTMF//oMTWhdrD6Jfe7d/vsn?=
 =?us-ascii?Q?Af8eN6RQI6CRO9S++BrLcG9pUIeWh9Vjl8Td0G4pi9smnchMPEdjJ3ThBCUO?=
 =?us-ascii?Q?HSxfzEOP7rOiX6Hxo+HCx2Cp05YR7d9buDIoE8D1wkd13JDkB4IKUFQ7xJI2?=
 =?us-ascii?Q?XM2f7UMf4oAn6kJsazX7b8d+KRMYhf9TcjFIn8coXwWxImy0HCZ4DsfKFoad?=
 =?us-ascii?Q?Uc0oSlfZG7bYYZReEtLlyQxMp5q5p71upt1NltqnLFODHtRqfQCFwk6ihKsQ?=
 =?us-ascii?Q?I6nSC++9p7YohZ4WiPVrpFnH2kkEKTfwoXhqZ5dRahleXNGpZgQiNuKuidYF?=
 =?us-ascii?Q?IVjSF1gfUgNR2v0BXiBPfqxYUBpNplfwkiBZ9nVJFfO02FatXIvxarD0xT2F?=
 =?us-ascii?Q?FifuHCuyWCCxR3rQ8ToS4ezH4F5cBp4oZG90E0jXcEM5LryqxG7c7ZDPyIMj?=
 =?us-ascii?Q?xEhPQKWnftu9TJXMSz49evgHxBwkDNqbu7qpmsuDXEZB4FAuJnMfq/aStdvw?=
 =?us-ascii?Q?Qbg+jrgZMxt9rK1dpfqcjAqiHcBq1SKp5hQSPkqi6zX8t2F+xCMln1HtEFkj?=
 =?us-ascii?Q?5QOfTk2+cq2BOcXOxK9mHt7hqm4FAGtagJvaNnq8QiivDpZV/W8jVYREoJqH?=
 =?us-ascii?Q?tdvMXZaK8Q2Cz8Hvl1PhI4xVQRnFDz+UIMcbUa0jBHLAiS5oggLSOIJG0ZY3?=
 =?us-ascii?Q?BXQt2KfjJq7wOKMsbj80g6HlMsuL4p2PIfXmMjxYDyXA4Q+6S+1UCe8TvwVv?=
 =?us-ascii?Q?0c97Sm+yjvDB5bmuhJPbpzFtpyU9tQfi+m4jRov2PKVe74QbSIETR0dURP3J?=
 =?us-ascii?Q?gDoraCsh+zrcnyAoRfzXMIoWhoiDsmabgOZFnvbaBx99chPPJMVKHALzLz+L?=
 =?us-ascii?Q?f8hpesUXsmgzdtkVYZvfBkEqWGIh+eS6GHlj36UVeapuWCixQs55tta32SPM?=
 =?us-ascii?Q?Ik+5osrJu2n/ti7IiuzsuqT5/kDwByleuoH0O8zC6Mx/X/xIBoRQ/JL5QU5+?=
 =?us-ascii?Q?1gvJg3iZlfykNo3jPYOiGstmkFZn3KiOg52RfykqGXfpZO+mbUBc3MBp2A1b?=
 =?us-ascii?Q?U4Vz3OfLU36AYEj7OPgunO4FCtna+QLKhuheBDNkk5rqRnzND7g7B/nAOEkQ?=
 =?us-ascii?Q?/wfI2hhLX6TjeFEolPLMXzYb9X/U6dfTRI7f+rFXmKN4QcbROmrxEkr6xd9D?=
 =?us-ascii?Q?kkrdLd5zxRaDoxZwI50SfgTUwvbt9HmUHSc+CtVeIN8f6b7dS4OhMb+8ab6l?=
 =?us-ascii?Q?Zy+Kq5G9gAxKTkvnIH3TrtsVfxlQ679uPrkJNM6EnWWEQSMjyxx2G9jvzS6x?=
 =?us-ascii?Q?OZ9hFrQAgdIGlgtH/btaNspkjCI8+xrlSaSstTNTOzgvxI1OhNKEHAdVxC/U?=
 =?us-ascii?Q?maggcLO0kYQJU1+raYavOUCb/7IlThbgYILFLjv15A57aYa61yDm8GninNQ2?=
 =?us-ascii?Q?DCCKq6ZKTDLZ6Aoo+4294mWmxUC6eVWhBTcX0Qw2hXLfbcSEh4d0yRTYcyKu?=
 =?us-ascii?Q?6pbHpb2Oy3unZunJw0NvxXVSC/BanWXfyM2ElxIy0zISzvxoP4s9u2vk7o7a?=
 =?us-ascii?Q?IJcW89aR608NJaP5REZMmLO27kN4+zer/iphRvr1dQFcK93rLHRLhI5cM096?=
 =?us-ascii?Q?c01L2H2RzU001n8GAAiJaTxRUXuRQhI=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99f101ab-337f-4cb8-c22b-08df5a6da8ca
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 05:38:34.3358 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nKQkYzkq/tQzAgK5qDhOa8LGQiZKnwaWJDkMLuultIqRfLPyM3ef43QXdJPBwzW2i7KT3apPgCFWYJE0+twJCxf7Q71tpWo6spk8Y/d9ZgY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR03MB989596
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

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Update the Stratix10 SoCDK MAINTAINERS entries to reflect current
ownership.

I have been contributing to Stratix10 boot support, including the
series "SoCFPGA: Update Boot Support for Stratix10 in U-Boot" [1].
My patches there covered switching to the upstream Linux DT,
combining boot-flash defconfigs, moving firmware register settings
into DT, SPL save/restore, system-manager enablement, DDR secure-
region support for the ATF flow, Stratix10 clock-driver refactor,
MMC clock compatibility, and SPL watchdog support. That work was
tested on the Stratix10 devkit with QSPI (UBI/UBIFS), SDMMC, and
RAM boot.

Patch 1 adds myself as a maintainer for the board. Patch 2 drops
Chin-Liang See, who has left the company and whose listed email
address is no longer valid

[1] https://patchwork.ozlabs.org/project/uboot/cover/20260605015503.11709-1-alif.zakuan.yuslaimi@altera.com/

Changes in v2:
- Patch 1: insert my M: entry in alphabetical order
- Patch 2: unchanged

Alif Zakuan Yuslaimi (2):
  MAINTAINERS: stratix10-socdk: add myself as maintainer
  MAINTAINERS: stratix10-socdk: drop departed maintainer

 board/altera/stratix10-socdk/MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

-- 
2.47.3

