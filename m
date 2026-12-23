Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75233606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 07:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eWg2tnly;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XdI5x68C
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D30940AB5;
	Wed, 23 Dec 2026 07:22:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id irZaWMbNrpFN; Wed, 23 Dec 2026 07:22:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 94A2940AB8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798010532;
	b=lf5+MHOxYDlpALeh/+6rTK9KtHe8c5Ci/GnlZmrTyVPHHsYlcQ/GIPoQain92knru9Wn
	 1rf6+ECntkgrCEVIE8B2vPOA02rtKs4Zp6CjvvdB1yz6Iy7/TEOE2j37iYGQmQfRsnclx
	 ImqnqiFug0Af0U03K+OMMwdqsbgYWXUwA3QGX603m6t2ttdGi9N9/7MdAcHXjz9r8dyNA
	 1m00kIbIzUqVCmlWJ6nD63BicpGPCk51XqTSCnBDH89aeQrodd71u+mKVzld4rubxtunn
	 QKkYsyDDvkslWfpiH90j5iV+tY6r0wTxMONMqe11tGORVTgmqBfH0P9AfCqDg8auqEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798010532;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Virus-Scanned:
	 X-Virus-Status:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=6VzLevuBdN2Os5+GK/xwWBE7vKYLKpl3eEflwFvNWC8=;
	b=cAWULnZEFgT7lPV6TMAjer+LTobGCnN76sdS58ycTtSdyn3usXB/8495As74aPuWXKvq
	 7f9tZCSF4KQiww/44+UGHPvtmJF8S2uaU/egHZoy6GGTDMWuGij7KxdXaKxC+VfV5HJMi
	 XWDRoRFPXlvI57y71c4t8i8rqDjpCVNIZmNmmuKu6bs0B+IIzry05zggz0cVRQrjdFQBO
	 50SBxJ7m0idI9mvg/A8SlA+kDH0J6N7iZWvAV+hdMXdtFS5RUTEv+QyeHLz35/e7N9Mju
	 nhGBS0nQvIqsP9+7r0UG9V8Ek+3MQzB482DSUI4hMvliu6wysGD92U6l3XZe4DLWkcw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798010532;
	bh=6VzLevuBdN2Os5+GK/xwWBE7vKYLKpl3eEflwFvNWC8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eWg2tnly6cKZ18Ov0hgT/47jK8WaGkVE0kJFFtQDTwkYIhqsCfcptsYnrivng+3fR
	 DT29KPQlqXBNieveIiehTYJdd/2XM94Vn2a2H4OmIdCXrC9fQyp8tsPKhAweh+5igw
	 jtpqkod/zk8o+QksZUrA931enNjGi64FS9XwhVIiQM3WjQFibPX9Lhorvox281D1Up
	 7kLwhvuRMKbaxddXW4iu+PPnNpZK7eNdDYpH72ObhMI/IJbyKXJ1sRtgijGBytjzCB
	 BHoYBIbe5ZDi7+uYZ1AYXVbfWp1bQ6Ixr5uzkXz7XfoLgqoWPDxEjCCHVZQlPFjwMW
	 CoxD/iXwrRatQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 94A2940AB8;
	Wed, 23 Dec 2026 07:22:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 021C32F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:22:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DC96A80A76
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:22:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U0Ka_GutjECv for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 07:22:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 61E6B80DBC
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XdI5x68C
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 61E6B80DBC
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:22:08 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 7BD7B83EF9; Wed, 23 Dec 2026 08:22:05 +0100 (CET)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 70FB88056B
 for <u-boot@lists.denx.de>; Wed, 23 Dec 2026 08:21:58 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=none (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=peng.fan@oss.nxp.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6VzLevuBdN2Os5+GK/xwWBE7vKYLKpl3eEflwFvNWC8=;
 b=XdI5x68CXR6L8S+pY9ZSgwIhkS9Iqb7eLal36zo/1/o37oeNMbseRywz9WJULqH9NgUcAIzb81T85Bft9hiO0JZDErQNXM+6x/Cn6NkHTtuGegz5CHom2sBo7wmvDnxq2oH0Umtv6jmyKtlV+GNyWTORria8+28wXVwxMq48BaH/DnZhESyzYmzJ6C15csHszXAgcxQO3VLKvr5/tB/6EQjK9NyVjuG7DK3YxnQ2PfySMFt5LB0tNiFpP6rYeE2bPb3in+qnwmri1R8Y8StdqT+jLwsX/kZkBgyuTnqP9gbndD6Aov+SGnbJaHj+g2AiZombjdMEJ7OzCeNc26EPJQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AS4PR04MB9549.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 07:21:54 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 07:21:54 +0000
Date: Wed, 23 Dec 2026 15:17:54 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: u-boot@lists.denx.de, Andre Przywara <andre.przywara@arm.com>,
 Hans de Goede <hdegoede@redhat.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@gentoo.org>,
 linux-sunxi@lists.linux.dev
Subject: Re: [PATCH 3/3] power: axp: Extend AXP318W SPL support with DCDC6/7
 and LDOs
Message-ID: <ayt1ogRrAr7jlN5I@nxa18884-linux-1.ap.freescale.net>
References: <20261123011534.1692975-1-alastair@d-silva.org>
 <20261123011534.1692975-4-alastair@d-silva.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123011534.1692975-4-alastair@d-silva.org>
X-ClientProxiedBy: SG2PR04CA0207.apcprd04.prod.outlook.com
 (2603:1096:4:187::9) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AS4PR04MB9549:EE_
X-MS-PublicTrafficType: Email
client-request-id: 81dab341-b469-47e9-a22a-419ae6ccf2f2
request-id: 1b242236-5b42-4b2a-bca5-08df60c56bf4
X-MS-Office365-Filtering-Correlation-Id: 1b242236-5b42-4b2a-bca5-08df60c56bf4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|19092799006|366016|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022075727099003|261009223027099003|261022105027099003|261028144727099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: /B5IeplbHrCXwjni6FGuhH1WxFJC+kPUxvYX+E/f43mM4aikGdb5ORbu4JFvwLrQhOQsP1KmuF5t7XhvWnTARm3JBKQstlq4ko4+TrF6D1Ou7iMAeYlFB2Nm58i5smG6V/UFtB7kZTOBIdzrtnftu2DKlMEOBc8WzRqF+sE4aHiUCHikR5hPo2TxGKCx36Vdos4Cj2m7DA6yr1iajCCBi51TBcqE3Wty/zZa6vlsBegNCVvABA+TV39mog14Rc4UCJAopuNi95Z7TJZYdhn0/+bWlcgYQLjydowo3pvik18IDKbxx9HImSIb/TqcguXYv7ulOYicPMoewLIb1FF8WuDgoxa/j6PO/w2qywDx/b6PSgpRndZrDwq08teWs8902C+mDDx/pkz1J655Oel/jP8xWeCIWCmjoZX9oPGfBwRP8XUHIgU+JwbdYKRoz3SfdegEcdo4b74qHfi7OShmEX/WO7MTf8ybe96xrTUQDQ2MJ6KyDJdd12XpEyf4/eOv+EuVtHPq/DRtPbEOOZ8jcY3uR4ivoANzJuTfpiSFRINjYUrfw4uXYN76+Oj8XQBSgEe70Ip6NKfB+57tUVSAmSRMJkRVRgqxg/kNdSwVTbyqDnsBpLc0iSVjHn4Ib1X5tz6lBl52y0OCJIAMXS29y3U5BZIINllEM3G1eXnrJx0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(19092799006)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261009223027099003)(261022105027099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rmwP4MYLktAj37A0a6DidQqWMngCBAh+PjmLgTJti1EZm617zc7FyzC0zuyy?=
 =?us-ascii?Q?69y8af8yu97c0dqFjdOgAPxjjpfdnytbKIY+ig9YAoLwBtNuDZeb+9c1eUjG?=
 =?us-ascii?Q?2hjbcSpg31/4UbvZSydV3a8NNzEMlio0CiXLsZCNcpPg2Lm8qHUQJT/ehgI2?=
 =?us-ascii?Q?qOHLlfvdzWNi6ZCdLoZJskYdE5gG3PsWqxC6QA8QQweTDxAaPcglkrkTjgIw?=
 =?us-ascii?Q?FkI5ZiavJ+FqSUwryE97WkGY/3PUO9VYm6ofcGfsMi/UvyWX2pJOjIRHAJOG?=
 =?us-ascii?Q?mpCOi1SgrKODV47NWtTkkBYcA2E/5hYEClCYCVUQDkZhMRHSFnU+lWmNZ2Gl?=
 =?us-ascii?Q?mCSK+2izmY8Uzu0EFy+nOmFVBSxc+vdEbGSbrvatHpMWl+svopq5s2gLh/+j?=
 =?us-ascii?Q?K3DJINaTE/qeT6JXwsIa6RnQOeUE1Bm9GMO6K5mwaa3FGqN1u7YobjBXIRBd?=
 =?us-ascii?Q?d8UK1k2da4pt/oIfEVFNaTGuM6X2sciqRADLtBnlcVcLsTjTxlEKFRILwWLy?=
 =?us-ascii?Q?qROUqCGElbWSBPhVmLTu6sBp0tGnPh+vnNxkqb04tVHnB05gdr65i8v10jza?=
 =?us-ascii?Q?wWbIpy9f4vdaYU8slSWcgtTv26kR/40XEzIiUzYLYRypYkj7NwDCjrJRzM4Y?=
 =?us-ascii?Q?p33cV13CuzP75tefh4q0j9Z8isEUvQwpX616gvvAzZCUp8j9v6CA4PwMvyQ7?=
 =?us-ascii?Q?c1qiFITXoARAEeivwy0e2cOPNADnj/MiwMVZsZfCyX9yvozHBMauEBtbXszR?=
 =?us-ascii?Q?xZhZEK6dS0a9We16tq8MUIWfw21KkhFkeejm4eA6uffkkY/bsp7OtAvo1ngT?=
 =?us-ascii?Q?fS8WU03wWoOCYsQ6m1ZqEAIz3d3TVZOOciPTsAQ/ntHieyEc5OHyeJvrABgQ?=
 =?us-ascii?Q?GKNjIDLtTi8Fe6ykEUQUA6Jsopv9W8+2hYd1q8E4NJ1FwljolG6pgKGU+Po5?=
 =?us-ascii?Q?vghfxpLMc3OGkyaX5vxwkrfEphaos0x30nZl4ktzhbCKbQDy2NRAi3zVibn8?=
 =?us-ascii?Q?9CL54V6ZNIRk8bmfueViZ6EQ9+nkWj/R6HT7iJ1fYDXYlgcCK21lVDX2r+LC?=
 =?us-ascii?Q?BJ69L62FViZlAdcK9bguD9H+39uJCrmFNUxv3iBtRNO7Hzm4idqSkqiVavEM?=
 =?us-ascii?Q?EVzuQjHlkDqnXJUe7hBB8IzjJl9+UNThgBpf95lu4kqWkhO8ufZW8VppJE/m?=
 =?us-ascii?Q?/Nhn7nfbZUc8yADM3j0N4v1UoARPolUs0yPeEIZb7meGM8K/9QeMY2Zk/owe?=
 =?us-ascii?Q?v0848fG8XravkXqh8IpZDhI/eakMMvKr6MaSjMXxnl3OuAaFSgPSKfeSp/hU?=
 =?us-ascii?Q?fdDdfuqxRp+3SpCdBK4NZcfP68FVTecwTAhUMugmy/qRcOTs6C+fWIYtVDaW?=
 =?us-ascii?Q?nVWe5cVpz1FPvACZ3TG0e8AOlQ45ybn41rntjFW5/mkEvdn3bWGzqzzZYXeT?=
 =?us-ascii?Q?xRiccgL9ieajJMN3RBVgVGu+q76FryGBLgJE2zVtni7lCPDTaG+NPRwY7ZJ6?=
 =?us-ascii?Q?9wldIGtf9+TWPpaG9VXc+wINRUmJ1UBKqrZLRto0GuEYCtR9AwCtY+nieXMG?=
 =?us-ascii?Q?/UyPyM1bcUA0yJPCcczfRQCDWIkfr4KDzpYdsEkmRR6e8EgVCQ1zvSiyI/Pg?=
 =?us-ascii?Q?a1M6x6w3S09hvauGHM28YwoyfLuRMFrzlHX35ovC+hvtyyMJL0ZCBOZSYyiB?=
 =?us-ascii?Q?7G6fvD1Q+rBL04fMoKgjN+bIaADB7YZ1K3om6Xq51gut8edkUkhv8doe4uEm?=
 =?us-ascii?Q?at4Ev7t7vGLdw+lltNjvGNWiLLGW94OKNpv8B5ikldjfDKJJ8561?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b242236-5b42-4b2a-bca5-08df60c56bf4
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:21:54.7339 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FP+P86vBglWOEYEoME9vO8MQEbqo8yBG1z4Mh9Er4pqIrvJiyU3GfV+B7RNKZBHJ98GqRfGc+GV7LSqwD/YZga7ICwYEPkOnL2VEZYbY/nJ8+tSZVRLluplnejSJRths
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9549
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_NONE autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 12:15:34PM +1100, Alastair D'Silva wrote:
>Commit 61c2f29bde1d ("power: regulator: enable AWP318W SPL support")
>added AXP318W DCDC1-DCDC5 descriptors to axp_spl.c.
>However, sunxi_board_init() still skips axp_init() when
>CONFIG_AXP318W_POWER is enabled.
>The Orange Pi 4 Pro also needs DCDC6, DCDC7, and ALDO/BLDO/DLDO/ELDO
>rails during SPL bringup.
>
>Add ALDO, BLDO, DLDO, and ELDO descriptors and setters for AXP318W.
>Update axp_set_reg() to use read-modify-write and skip -1 OTP defaults.
>Add DCDC6, DCDC7, and BLDO1-4 Kconfig options and wire AXP318W_POWER
>into sunxi_board_init().
>
>Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
>---
> board/sunxi/board.c     |  23 +++++++-
> drivers/power/Kconfig   | 110 +++++++++++++++++++++++++++++++------
> drivers/power/axp_spl.c | 119 +++++++++++++++++++++++++++++++++++++---
> include/axp_pmic.h      |   3 +
> 4 files changed, 229 insertions(+), 26 deletions(-)
>
>diff --git a/board/sunxi/board.c b/board/sunxi/board.c
>index 3d1afec7c66..299faa890b9 100644
>--- a/board/sunxi/board.c
>+++ b/board/sunxi/board.c
>@@ -586,9 +586,10 @@ void sunxi_board_init(void)
> 	defined CONFIG_AXP221_POWER || defined CONFIG_AXP305_POWER || \
> 	defined CONFIG_AXP809_POWER || defined CONFIG_AXP818_POWER || \
> 	defined CONFIG_AXP313_POWER || defined CONFIG_AXP717_POWER || \
>-	defined CONFIG_AXP803_POWER
>+	defined CONFIG_AXP803_POWER || defined CONFIG_AXP318W_POWER
> 	power_failed = axp_init();
> 
>+#ifdef AXP_POWER_STATUS
> 	if (IS_ENABLED(CONFIG_AXP_DISABLE_BOOT_ON_POWERON) && !power_failed) {
> 		u8 boot_reason;
> 
>@@ -598,6 +599,7 @@ void sunxi_board_init(void)
> 			pmic_bus_write(0x32, BIT(7));
> 		}
> 	}
>+#endif
> 
> #ifdef CONFIG_AXP_DCDC1_VOLT
> 	power_failed |= axp_set_dcdc1(CONFIG_AXP_DCDC1_VOLT);
>@@ -614,6 +616,12 @@ void sunxi_board_init(void)
> #ifdef CONFIG_AXP_DCDC5_VOLT
> 	power_failed |= axp_set_dcdc5(CONFIG_AXP_DCDC5_VOLT);
> #endif
>+#ifdef CONFIG_AXP_DCDC6_VOLT
>+	power_failed |= axp_set_dcdc6(CONFIG_AXP_DCDC6_VOLT);
>+#endif
>+#ifdef CONFIG_AXP_DCDC7_VOLT
>+	power_failed |= axp_set_dcdc7(CONFIG_AXP_DCDC7_VOLT);
>+#endif

Have sunxi board been considered to use OF for such configurations?

I would avoid lots ifdef and use Kconfig to define the voltage values.

Thanks
Peng

