Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0227A606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 07:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dBTMuFWi;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=sk7tNPKS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C8D6481F28;
	Wed, 16 Dec 2026 07:13:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uhwD0VFhPov0; Wed, 16 Dec 2026 07:13:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2244381FC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797405203;
	b=lL42vHvExC2N+WC7TssdrKnpWPzkArq37/V7Fus2LqicP+6jCded8diD+NV4jLAv5dWo
	 s+Eo16w0pZFU69L5bBRkCTGO0NSW9CRf7KBZaP4avdf34w+7Y3VOHaI+S7+Q6EdZo0598
	 FZwqCibNFZtGJU/qePcr6skr5HOzJy+9VrLcptfLaGBklnLDQyVm/EhFMMB7uOfzJZWS7
	 bqJjpmBCD3IGjtpc5HcFdVM8uo+cXZlzyo3a5IPE42U7G1wl9MlDdxdrA9zc6x+HQ0iqY
	 hc3c4jej+CAbDK43Cmi34re8xiHHCX59fIBSBa8mcthgaCv5roDP9lVSMSEA7xMHw2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797405203;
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
	bh=nqlkUg94Po+W7xgc7x4TXj8du4EnxsfRfPnWJu8jaCo=;
	b=sNCJARWvQIWqNzDOgX2qK6Td+RfVOCcOKyKpIimfm0jy6JxrkqmzUzBnfcl0qdnNW4q5
	 soDMgOBFjGIjYTUfFLkvin/nITdRBeG0KyIBjY6bL0KKqm4HYineoQznNtk74ZC8qZQu4
	 iYHQTIGe9a21+c7M2Vzg/8G4y+q0wyh6IERej9p+cwpcfa7RqXBWFKgYYN7ZTAxVBdgen
	 vx1/K81WE/peGX+eX3fdfsaKGXCq6r4PoISHLSjsxERfzkTydIhBze8vg0oKJUJR+9saN
	 DtOFKUOTjXLvSSM4isfkYnLFmy6rcLMYRGOavTq/50Q0yju9NcQUTqJ4cGRu9RkWAZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797405203;
	bh=nqlkUg94Po+W7xgc7x4TXj8du4EnxsfRfPnWJu8jaCo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dBTMuFWi0iDm39KRwDxtzMBQgNoIIcwxqe/sHIBFhY5+5MVQ0ORe3D0sU1GNbcgVF
	 7ztqGDu25GraCPo9yIpnZNmtSJ8Pk/xxUPHnk4tsOhlLxMZwE7AmLtwTc0uLT0+ANS
	 JoR7boofpGHqjjrMcSnOv3NxPtOgYh7wTjBX0l3v4vaxjICNkh2yb52qo73jW8uYo3
	 qrFcwNhjULzNGEVJgfZ6aACti+5XgO9dO4nkxMJqLfjCTaEFYNOvSBUJd9I17nY4gp
	 RIoh0BQ8/vPkQRPwT/BxmzOM4i6jpoSFzhkpblKJ0mJsh8GHCux8tsX7ocBk6YzWI8
	 4OEBbBCtU5Zgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2244381FC2;
	Wed, 16 Dec 2026 07:13:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 91730105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:13:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7D58D400C0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:13:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qCoqjg0RV9kC for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 07:13:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 01BAB4009B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c005::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c005::5;
 helo=co1pr03cu002.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=sk7tNPKS
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c005::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 01BAB4009B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nqlkUg94Po+W7xgc7x4TXj8du4EnxsfRfPnWJu8jaCo=;
 b=sk7tNPKS7IymdHHGqEE48uHvVMIUk9WTjPHjKoFHBpGMwP74zscLXDv7eSFbq59Q0vKbukhCb5R4B1QNpGCyKNMqwBjNs3JqOUrPUaArBpZ2A+O8Dfe1OcxXvWQu0KiiwNo+QNX0Kd3ESyoO/7APLR+6E2ias7E+pQXeDx4qbV7fpEmUyqbWR+Jhn9Ftln3MmBuP/Ue7KiVxKqKFAlNDMFvOuhOw9vQwV7MEDKsaVO/b7sBlRmwMgZi3eIJ3KPA+y5AURfcnt1q3uopoiY4ycditfyi097RAokLcfXIHTSKFxoYYE9ek3LTiV4+9OigGfByWWqFT2xR9nAMbsX3ApQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by BY5PR03MB5094.namprd03.prod.outlook.com (2603:10b6:a03:1f1::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 07:13:14 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 07:13:14 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH] MAINTAINERS: agilex3-socdk: add myself as maintainer
Date: Wed, 16 Dec 2026 15:13:04 +0800
Message-Id: <20261216071304.1167990-1-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.32.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0025.namprd05.prod.outlook.com
 (2603:10b6:a03:74::19) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|BY5PR03MB5094:EE_
X-MS-Office365-Filtering-Correlation-Id: 473642cd-cd30-44b2-7543-08df5b440cae
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|55112099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: pL/h6OoSmUF0WA2FMghvGMqT2NEyniNSup7wfQmzm3y567Blxha6phyKY0NlTETSopN1U50C4eqG1wM8S/OrvWHIljGPq4/ZVZOr7PbjvO66nWgQZoshhk40bZanIaap1760eCn2fQRiPzOcjjvjcVOzdeQMSu88kiWczsbKPLVEnGbU/crH+1kqzwdUtUcHg224y0h72vTmgc1+Tb21xpk0jliKQVx7eBfjWPuSbZxVfTTWvFhbNvOP/x5F8gvGY8FwRHJlKtPHw8j4Yb5Stbem75XyWbvTMm21+LlgV1NKy1u2oIsDu7P33oIUS1e6jL5/9zWIlOIA/cj0VqZmKAmlZCyQWlFsAWtSfAJFZlncHfd/QnEUW5/UdZElOx2h3DiH4UJLoVVpPtncvduQa17BjCsKewrkYt+5OaXRNV/NXQOWb+Y/G7xOoWz6ha15TNDIMwkPdjQbcQPufGj8nVnR4+gF3q+vfrpMktWgGk8qz6Jjjp1JSDEAEj3TeaQ65WmJkyzkJcFqemAktAdVox8+M3iK/MO1YDvZhkDhnJ/IypukUlBhhbGq+t9vTkDdVn5e976kNX2UT+zmMmumg8fYDM4puDN0OGZQvtIsU3vHwoKLBA832kfZcpeOWDqULAagIdeNqDUSm1fMvUAAQ93eu339sK1CYBcVuv1b2p4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(55112099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?23fnhOM6k4YAe3eU/eIveL8h4wDD4QVmXWw7Bm6QaSZpkr8MMx4yX3U+CBoA?=
 =?us-ascii?Q?90GDihNiiEpzR3fnaELhzelzgPDhMlASJS2yoyHWzKTmmjo+cCUY9PR4nHOt?=
 =?us-ascii?Q?ZvIonhviQopGHH/AMvVyUaVnjjSEcqaIlEMYrd/KPhbLk4xjoP+710mSFYNJ?=
 =?us-ascii?Q?oMCKQ76/iGAqf/YfI/zqKRT4QmtQ3lUVqQQrD7KTJQXDLiv5dDOJKzjdwRnx?=
 =?us-ascii?Q?J1iz8hYXDFU0d4CUhghvFH9TuZ8cj5ThCd3Np6vMNSFgfiwNhcF23Mj1G9nd?=
 =?us-ascii?Q?SgfXt1BSAgQTOqNFkS7UsHHlE1V4j9UO930CwsmGocRDad1rX02XnUdz9kc/?=
 =?us-ascii?Q?enNDGpDJr+6iq7Gfj1i8NKXvfeHnPVUYNwUf//oIuiGLU5ThVSjRpOnhuoRM?=
 =?us-ascii?Q?zn5YQCsbSk5y+3ra9yEYXSUG3JrG9sP+LYsnhTyVmYRQqszKic3/z90HeICH?=
 =?us-ascii?Q?ejWxijUbdQXM1/A2MObvR9w9pD+yeUBlwQQzIYHdRvzO0Jqak1WOtqkRIvFq?=
 =?us-ascii?Q?Exx8vloegGAcmjYz6Ghgxvl9s0agq4PhmFcSwLKIO/4tH5r2o2DSh3xGAkiG?=
 =?us-ascii?Q?2fi/5ERmftyXIOlp/Gd+NEo+QlbDETQKz9UFzpx79rEPeWZ0c7XXZfBq4XjG?=
 =?us-ascii?Q?o19EHXynpkZfTvkndcHmlOgfjgV4TnNXWZyXCHbbg1ki+dgNHEldGhm1Tprb?=
 =?us-ascii?Q?yqmlCYI0Z1GqHZ2tOO1ed/9y9y4ufr+iZHxR5ErlO+RNPufYC2nt+hQyTuZC?=
 =?us-ascii?Q?Mn226ZHRiQJvPn8EKgyivCpO2jhdfuQSZgdKAE3rMGYYUUEQ7cRj7UbRIc9V?=
 =?us-ascii?Q?CX7upl4klT4/pgILD9Arfb35+b0vc/orLxeRMOulfhZF7O0RPEgAeJplSF3e?=
 =?us-ascii?Q?wwD8esHnIgZ+p/ZMExJDRPine2J/VIFl4mdKa0qEQQ/R+obo43nglrKdRfO7?=
 =?us-ascii?Q?0tVjk9wcZfS/kLXjoTPkseyieSWwlnTdaNBE/SZVyFBaulZbv2Ev44uFNTb8?=
 =?us-ascii?Q?5rCVtvJ9zoSZy6DX76kwCDqa2lUYajgi0ht6LG3o+w3tYW2KUrhJZTpGonw2?=
 =?us-ascii?Q?ndxmvhkrpVUWglPyFBT+ay3IDPYn9y7jW5ae7wCxmbkWIyDABPs0u1ij8A5w?=
 =?us-ascii?Q?CMlTIYAnygvoVytFBsaBo8eq6a5CgFeW6lj/R/ElZ2HyjREKNO0Gy8wfeSW8?=
 =?us-ascii?Q?jMoi1mCiHUwBssLjC/6GW1MoIlloz/nNfgkb8iCdkvYFiIRQ9ygpu86+RiHW?=
 =?us-ascii?Q?X0pdPUACPnufnK72iaMKoOnH+UZg1z2OakUo4PswV105vrV6mv6pNhE3fIG+?=
 =?us-ascii?Q?H3P2itXi9quMoCelnRSm2ZuG0QjI7EwkXe3wNT2HfeXEVaWg77MuGhZseCFx?=
 =?us-ascii?Q?bt3maiHcLohQTTfupaNMnA+dOX7/1DRN7JGnxm7HzRXZYiEcOviLPfL9ePto?=
 =?us-ascii?Q?m/2GyWPAj2IAIT3bKM/EZTBPylfwtanf/jS6IsupP2qO6yly9J9wjMd13CCH?=
 =?us-ascii?Q?dwQSbZcDrnqUpsLvCh0WJro67ybzs7/5zcWD5ihhGwHTA4Qqwf9ycNyZ+RmC?=
 =?us-ascii?Q?XaSHlx8MiaEXtr6GEpSkGr4VXSuMmsa32/0dRnHmmAkSKXm2sECNHBEm4B/e?=
 =?us-ascii?Q?GPsbEpmrMue5ci69icdYoc3ZBR7+dCEhEJdpZWdyjUOJF2uX9ItrxrPm39ND?=
 =?us-ascii?Q?W004GtxAgpAg/Fkyjw5YV6MIpMr6jAQLr1rqotTQr83lQqEdVE2FldgSgqk9?=
 =?us-ascii?Q?2LL8ZlwnRMB7Q+epsUHkTCgT3WU5yShcyuTEMTxwE3J/e3xAW7t0?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 473642cd-cd30-44b2-7543-08df5b440cae
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:13:14.3721 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m8mlu2r25NJE41ObGu2h6bsgCdfXGMLkEUz6ZizS44A2/rzry79JLOB1VQNeT3FNyNi8iG7d+8JmDZ6NgwVCZHSlwiYFmZ9YvvbXf3Lc2a4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR03MB5094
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

Add a MAINTAINERS entry for the Agilex3 SoCDK board, covering
the board directory, device trees, config header, and defconfig.

Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
---
 board/altera/agilex3-socdk/MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 board/altera/agilex3-socdk/MAINTAINERS

diff --git a/board/altera/agilex3-socdk/MAINTAINERS b/board/altera/agilex3-socdk/MAINTAINERS
new file mode 100644
index 00000000000..2b52cf04106
--- /dev/null
+++ b/board/altera/agilex3-socdk/MAINTAINERS
@@ -0,0 +1,8 @@
+SOCFPGA BOARD
+M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
+S:	Maintained
+F:	board/altera/agilex3-socdk/
+F:	arch/arm/dts/socfpga_agilex3_socdk.dts
+F:	arch/arm/dts/socfpga_agilex3_socdk-u-boot.dtsi
+F:	include/configs/socfpga_agilex3_socdk.h
+F:	configs/socfpga_agilex3_defconfig
-- 
2.47.3

