Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6869606A336
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J028Wrs8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B28C560F77;
	Thu, 17 Dec 2026 18:53:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 74h9sXf2e59z; Thu, 17 Dec 2026 18:53:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 163AE60B97
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533586;
	b=YZosiG/Uj9lOCtlqju7O47Nf8E2kBkTEtwei/IaOJnlMmKqvDiazuYUV9SK1R5e5KEaP
	 hir4OGOoD/1TubqJg5HXxKczmoia54ZU/LKcV65uGv7VXtnG5rEqYkxdY0JpDHEqXrye7
	 5fmAet8DfYILmtylRneBjdCAKhqo1Erpoht+fvKf5Cit5tk1J/m0/ooKmmGwqtkm1hJ9y
	 8PSy5pd0r3hIVevDcxOVHbCrj8Zg/RK2oQrMeAYw3d9m2yJreK5Xf3ZUf6lI/JyOxLYEu
	 NV/+gZqShbm6nZRBo0qJcfdqn25fnuHPuXnSQWXA67d/rXIwZ0l4IBygAZl6TNElG0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533586;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=ydGfUDkdiuzisNTlk3HpuYx6YDKsNo3xDBfwLmjdmck=;
	b=QDhqbjBevuhi/Hpn6fPCdsL866qY9pfeHYRoUCccjsTKRXxYAxKFOnnw0BFagPGuKZD2
	 yISS/KeXh0kGNq0sXpJmIMDni69z5txp43ENSafU6r0fcJxlmE4ZfrBq3/36klCJEcrXS
	 A17iTlIDipLtqtd9+HRVelIMwGwCJVbIawKfDvmAmf0zG3t6LF7iP+L627++54j2oH0hJ
	 LR5LbA68GGgPyUULbvDJ8JUogWLK76qk6upFdL+XyaPJYsMUv8FhBrQh1n8BWBIe1k2gO
	 zk+GntyZ6nS09pYpal3d/eGyXjWEIk2RW6MfZJgKRVsKioW3S9iAUSshieh4epJx67w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533586;
	bh=ydGfUDkdiuzisNTlk3HpuYx6YDKsNo3xDBfwLmjdmck=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=J028Wrs8e2ZE9ayRrIj2atUS39e4mH8Gt7grs51weG57RtVZx5Re98LPRvQjjbGBh
	 0Hh3afbIZNywUjGku7NckG5RAxyD2/6WVxMrkqxIs/IVUaOK4ADGWYC3OGW9r1XI/M
	 1LhnlH6glSALS+MxFyrCB3dAGPdsvdD6NRQQNg3QyKzhbAHMJC73tACmntdhcYWT/U
	 jgsrIYB6ne9dubw7DlXZb56rJsdPvd4VCX2JDIKt28lQRzpcOU+RpyFSet7+CB+JRK
	 U3jC65KspW1UpJZgBYMbWZ4aIZlcweY9xi+WN/8m7l6+n5r4bE8iZ0GlIsGLI2ZcXB
	 lO/wgESnYEr2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 163AE60B97;
	Thu, 17 Dec 2026 18:53:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D4413C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:53:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D061B40346
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:53:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8WuXjqBwzwyL for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:53:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0114A40060
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70f;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070f.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0114A40060
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:53:01 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0695.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Thu, 17 Dec
 2026 18:52:56 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:52:56 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/2] ufs: Descriptor writes and logical unit configuration
Date: Fri, 18 Dec 2026 02:52:37 +0800
Message-ID: <20261217185239.974023-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0034.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::12) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0695:EE_
X-MS-Office365-Filtering-Correlation-Id: 4234b4a2-9b1e-44ca-56dd-08df5c6ef6cd
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|18002099003|38350700014|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 4DMGG7q74QsoqEUaMMzhI+/BiYo9LZamO+jMzRAS0wLjNL4lvLR1UIKCFYs4O40X1n/KHft/hIi5WywOZ4Vb2doEB93yfanjTO+bLmk7zUC9pGgPF8LTtJwNI2FZCZvGSo5De8KTQnm1gifXnJft4b26gQzPL6tpzewJoUK0KWuS8XxaAq9J/IbXQQ9ywQxzA/KZnzHiyCzbY9MysoQtZatN/AuqQeGvUdihybER72tiXpFsm2GHBMhFMvBzCwkfQLj2EjaXEbV+UcNv/iQ2r2i6jk1OCrrz+Bu3TGajPnPYeIVUH3xlN3moP4oo4NEW09ypS9adIQ7C7gAucFRW0vwJ7Ye55hWxKhFqkRyeGypUrj8GZPTwK4ptdenA5Hbkq3G6ttzy8WGIWeM8pnI4ZMr9CdVIkxwBznsDZ/t5pd8TepBoax4/HRQ6kYKHiBkXBejsnwdu5fnpP9/JBBFLHYilIXIUr4Gqy/aHG9pFvetm2v9CR3jL1l9f2Kzs0PEIj9H50nchq/TyfnV+/rVYao+4/EQxJT5bR9zLa/kjYQJsBK+89HPywUSx15EZXGin
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(18002099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ejlkBZ8Vj22V6cvnjsyuFturniwdS0ITPQHfrjo633pOfwSkZW866VMis5Wa?=
 =?us-ascii?Q?OCmCp2DH/RnPpqKz/ti1+vrapDLUALLgTJfrIEmGkd+0PHGlO66AqwOstyVX?=
 =?us-ascii?Q?kZwG0k58TOWH2Pe3c9isyFn+RgjNkYjik+JjLopWIveqjAMraxR1ftZzhWQa?=
 =?us-ascii?Q?0e8CZSITLMoQ85ksGKwAsB1iCs/pjE3phIBB4kppkbhrGnqURMbWMe8UpQBW?=
 =?us-ascii?Q?ZqQKDom93S322p16QJfdblbSgzy5ZjN623H89aO8XnAEWE0BN0Qo6/7XEZOB?=
 =?us-ascii?Q?YWsMrxRjA9ZwoH7cOyRabeqt1mQyEidL9G4rqxjmCfoPyQNwHX4km5m1twaw?=
 =?us-ascii?Q?45znC4yGcAcuoMQc5lJ39raKEZRUWiZoRDLAqX093EjcAjp390Ie8tGMK9OW?=
 =?us-ascii?Q?G917ri+WxpAk3I5tOh4b15E1NkGy+fZhofQENcBWAWDRayJz/BuwTWZX7ch+?=
 =?us-ascii?Q?SQp3XosxujgSWQ1I3qjUfhv3j5palXTc3KBYxrEn3UCAxrSp+hXXdcY5mMEU?=
 =?us-ascii?Q?ZE+aDcgc+ap0//iWYISC8RPF9FwbZ77qLAHwrvvWngudsg9JC3ezitQViLdk?=
 =?us-ascii?Q?cjRyB+sCVMOpoD5K58xVBnv8AUrSH3XPfBNSgd2HCGe57Gz7vze+5eMCSDrr?=
 =?us-ascii?Q?JGA5xUgytTy3PJa/Xp617TLKocIGF7BQ9MEdHwfVawsva057vL4qigh/beJl?=
 =?us-ascii?Q?sjzrWcQpUm400pvyIa5wN3l/3pIp+P4m/Wv2b7z2rAReS1FW6lGFyrqLND0o?=
 =?us-ascii?Q?jpO4vCN2aS6ATzstvrwe4tZcgBKrdPaNxDs+NplYqw+vGoNuur7/zvem5on3?=
 =?us-ascii?Q?1TeG0B2lyBbdCpqWokP8pofu+9ZbDreQ8UqCVnLZpH0DZeIKLFYX28juaJH2?=
 =?us-ascii?Q?VYnOmLWvajROS5CtpeplhZQ+k5qgtTyOeORM12k/ik85qa1L+NyrlDDHutYJ?=
 =?us-ascii?Q?bgTE1ZKZl5W5uqP4WdNKaX9HC0fDn/QUbXu+vFFZltzPu15EIxLYlTsX3sU+?=
 =?us-ascii?Q?MFO/G8S6NE7r+2C/jz2paAQAkQKem1mQllm8hYzahmIsmHdkoSgKDSYG/bNC?=
 =?us-ascii?Q?OPdqeGFC8jrKDeSsDzhPowTGydp1Ut7+tuuHcxvD8zimBVlai44ZJn2XBJkV?=
 =?us-ascii?Q?3wlic4wOlv+ehKje7xHIRt0w4euRBV5SUwwezozb/ZjAplBaFqbvL9nRNtu1?=
 =?us-ascii?Q?f+xrz2Z9bkPkZEGE7WP0dmoUfw3OVe9dZNWIU/PkKJX+vptsAxHdjMBPv6Xc?=
 =?us-ascii?Q?qbWdqKfaa8kl6VsWAgX/E7Fi+PUU7fw1KYJfaKpQxSfMhjetvqkIPm0M7Ydf?=
 =?us-ascii?Q?1oV5OvtqAvxJyDmjtZYDA22stv0AW/OycMfpEyOY9cglbf/a2MsCUKC3UNN8?=
 =?us-ascii?Q?XxF+1Y95kOCIszPzswsz/llqds6DY5V+wHhzuNLTY2EjjEWljpMOBiVfN1zQ?=
 =?us-ascii?Q?v1Y56Dyj0+tOlXwRwyPPBAKLJrHxNzv8Mjgk0bedHoi0q7aMb3pMbz4XXwsq?=
 =?us-ascii?Q?B1uOqVlP9Mrzm6BuFi+xjrNWFxpcpNJknQvK1cZ361XaasbJ2Cz/+CJ/ZCX/?=
 =?us-ascii?Q?WVhPgHGhroD66CiQawBLNczeHXI/1IBicAbB8xCvU0WfZnSwkZY302OBHzXb?=
 =?us-ascii?Q?eVYUNwZhwm9MgEUCrO16PWIyIooE49M+yA+qsrE3K8N910b1I8H9rSd8Tiys?=
 =?us-ascii?Q?FChjW1HkVtf5WQhDTG+y5I/zhDkZFNczfYwRPnEqcN/9rOg+2tYhnXFc0E7l?=
 =?us-ascii?Q?cz5oRsBEFOGciGP/sGNIpOcPpp1JTBg=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4234b4a2-9b1e-44ca-56dd-08df5c6ef6cd
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:52:56.9110 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jm8e0J1bB6k3O8GaVkCINbxyBUX79/YNw+Vd5iB8aAJGj9+MJVwmlJI/O9JtqxCZR1x6/b4LHrs+uzpHyJWjiIgHCIhhAsfItJO/8M8QixE=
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Let a board see and change the logical unit layout of its UFS device
from U-Boot:

- Patch 1 adds descriptor writes, and reads the geometry descriptor at
  probe for the number of logical units and the raw capacity.
- Patch 2 adds listing, creation and removal of logical units, by
  reading and writing configuration descriptor 0.

Probe now also reads the geometry descriptor, and a device on which
that fails no longer probes.

Depends on "scsi: ufs: Service cyclic tasks, and two cache fixes",
whose patch 3 makes WRITE DESCRIPTOR work on hosts without coherent
DMA. The ufs subcommands that call these functions are in "ufs: RPMB,
write protection and the ufs subcommands".

Joshua Yeong (2):
  ufs: Add descriptor writes and read the geometry descriptor
  ufs: Add logical unit listing, creation and removal

 drivers/ufs/ufs-uclass.c | 272 +++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs.h        |  70 ++++++++++
 include/ufs.h            |  37 ++++++
 3 files changed, 379 insertions(+)

-- 
2.43.0

