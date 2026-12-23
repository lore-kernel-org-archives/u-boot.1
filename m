Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A517A606A693
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 03:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MGGv2N0V
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 77524608D9;
	Wed, 23 Dec 2026 03:33:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SLuaF66L1zDL; Wed, 23 Dec 2026 03:33:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB359606A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797996833;
	b=PBkGqCgF5qI8xOF4Xum9Qn5o0ti9FYnrEg7CnAOOcDSZnOlX7mF6o9+O3aOXTkd2tBux
	 V+VCpGVNjKcwhcRg/j/S2LAfc4eSFD+5AbtocfvzVdOF9PjouCxZsZaOTsk3TLohdU0HY
	 Tn7Uds04ock3kj38QD3ucM5v20e8ZuOtgImjCND1cNnyXoP4AO8nepRctIOCcD2153Ikz
	 FQ3sPgsrF7kEo8BmQYIAlzDbDajQqMl4cFE5aCIDRXvvA43XY2z0/luYHxvnj5vmzYc3y
	 d3OonhI/34oOdBnpj0hmXVKWWeJf6SJT6O6OpvV2fY+ufPev91IIOcU5bIzoA2rIgvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797996833;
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
	bh=PcvSV6aqynpFi8vsv4EBpYcLk+v5m4tYsnFbW4vfQh8=;
	b=YYur1UCI4sXzjZPKoubX8q954iLUXWd8/RS0xFZSCQ0W31D3OyKFQFA7EKTYKyNbI08t
	 jXSJzgWaFmY0M7Ja9aNSWbTHcAYebCfqSVBFKWoas4IIh5w2XmS+I/e2irQu4hC5H/mDf
	 +p5FF3ScCLk9jP563aPXE/eb2Qq/d570zh0zMW4C3+yf4MfpgNTe32Chln/RgsFmDCbPt
	 Jn3+WBzgcDYzGWmJy95vC4v3UFV/K80oXUth11xLK79eEuXC4O4jTBJj7fcfobu+9jYbF
	 uVoAbbtC7b4UVyo4IyrPt5KdawIF+rthjGA/COJRoqncahmSZDR1wSWdA2xadiABcog==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797996833;
	bh=PcvSV6aqynpFi8vsv4EBpYcLk+v5m4tYsnFbW4vfQh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MGGv2N0VkAyQr2D1NGhZ/7BA0cSMNYUZypuWj7tx/MWurnI7VMEKc3XqF2gTDC5y6
	 yGnQzS8wnRXNWTokm5YcCt0jtRYKt/mDyp4eVoq9/KqhPkylPmqaTKj0cG4pAhZcee
	 sTHrnFH0XcH+fTNIo9sIhZMdZZeQ80dP4K2ZGdWqYQjYqskaY/Y3rj9eGTJy9V0V+t
	 iqtEvWRVH7HIzZJPNKnvz0u1RH5gYLW2m/LilyQV8MBjXcBP3qVemIqb8w6DSvKvh1
	 CzVslGeyS+Xqq4DzzvtrUp7sEhKX0dEdq2ojeqoJIyUvMfRf+VMRZHsSImMAUGkfwn
	 Bv/6PoEckbxog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB359606A8;
	Wed, 23 Dec 2026 03:33:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A9058352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:33:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8D5D780AD6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:33:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jRWmmMIlKVpl for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 03:33:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5AD5F80AD0
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::718"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::718;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20718.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::718])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5AD5F80AD0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:33:48 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0503.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 03:33:44 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 03:33:44 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, quentin.schulz@cherry.de, sjg@chromium.org,
 marek.vasut+renesas@mailbox.org, iwamatsu@nigauri.org,
 neil.armstrong@linaro.org, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 2/2] dm: read: Return u32 from dev_read_u32_default()
Date: Wed, 23 Dec 2026 11:32:30 +0800
Message-ID: <20261223033230.2956214-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223033230.2956214-1-joshua.yeong@starfivetech.com>
References: <20261223033230.2956214-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0027.CHNPR01.prod.partner.outlook.cn (10.2.8.20)
 To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn (10.43.32.82)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0503:EE_
X-MS-Office365-Filtering-Correlation-Id: 11817754-76d2-4213-d493-08df60a58bfd
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|52116014|376014|56012099006|6133799003|38350700014|18002099003|22082099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: EF7VZMtVW7n+9oah/Eu+Itoe+nhGHv7hhMKohqlt3R5C6bEz/b3Meyzh4cN0HEOzbHn4Rm7Oy5Ap2F+MtRIcq7I6ooSDsIbfpFKtCr5IBlPkDFTa6rvoehXubQ31GKASjSMSUqUCkh9+Op6+z91L+sv0io2WzmfK3NTqIOxJ8u2jfALeiK5VFyUsYaNN5PlH3+I9UEHPcYiTkO7ctgJURjqmJgShyV8ICGfpt9uUcl+0bi/Ah50YniGxl/DQE8PoKWOnlr2byr4hAjHoa0fDl1P0JK3j//W9z7IWKV2Wl8+xhi/MFFxLLd6kP4RKU5LhF1VNJEBgPMzN2wlxILi66MDvZ2CW9pZZQIjiGUQIkMgFjY6uqoPmVekx7mziMzLPJ7NhfnFi2dACOk22Z9/aQBrZCSwofoMUFRoJLSsoGlrV0qphytR30aVemOrxPatyeqvVTh0mQU/sOj7SeGCJrA5RRBI7KhIiCD6dZql79IPEZkrZWb8MrzOAC0kylkYhV1+IOpJEy7udq10edJ7r+vxuYqV+tnoGbTVKCQ2klb/LgFS4bktzIFLuUjhL8ZBa
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(376014)(56012099006)(6133799003)(38350700014)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qZZQYnU4bDEe7kQ/HNOqzViJgTA9F7Fb8KssdNZGmMXn2eUkK+laS+7AEgn1?=
 =?us-ascii?Q?0Z0T2Y6NP6P3NDx4Kx1BgRojHCpWi5opjVZkR9zFIlLTaELhzdR8N/m0xndj?=
 =?us-ascii?Q?f1gVidL2PGbM4nBtyutc/uSdGmw4WG/uEqG0El6r+YG86WwS/WqcR6nCEthp?=
 =?us-ascii?Q?18LkdTqsvmocpEZjfcFkS4X1EOmWZ4yPai72zDl3+xX0lwDhkBgC2trj+DIm?=
 =?us-ascii?Q?n70YgKvlaObbvC2hw1TtO53nG5xIGrsHiQhNECam0XUX0TJJ8dj/Kcdvl88o?=
 =?us-ascii?Q?q5u2RUKyOzWvRVKgDaLhXb5a5taoeseBPG51iLAAQbaMyLzX0x0N/NIbJj1H?=
 =?us-ascii?Q?EWxPEpow0N2L+bU3G9T6TlhuriIKP8z0Fjf09dYNHRMoMtj7YAA0XvL0eJIs?=
 =?us-ascii?Q?NgeJP9ELsX83Yb+ATPLSPBd2uXoIn4Q3QibaRcazIr+2Zg3PC6mRw74Tetad?=
 =?us-ascii?Q?0kcC76zK//FSGAOpoOYgv3vIvnJcPPY3XywhzpnJ+MtG2Vxa2GUagmrtK27H?=
 =?us-ascii?Q?qHAy99FgOOp13i4fQvwbumQ4OM5MBz6yiXK9zNPeOqVWNx8OVN815pMj4D4R?=
 =?us-ascii?Q?OlvoWzvMp+Jz91YlOIQ+wMo7DmfaoazurcQ90FKwyG50f2bYTr38SBO7TAL8?=
 =?us-ascii?Q?iEzKvAf/7cRtXUGEdj44vszinnszR8jaGQLBlosjQefnG5/18Rx5jgeFRs2m?=
 =?us-ascii?Q?DdJZpy6V2DTIfzyRMKXsfRK+HlW1D6K81Nh0SnEfVY//Wg54ELPIO5cyL09i?=
 =?us-ascii?Q?2xap8lunDIW9yqeQkDH6gVVm/Ckn3ATkt+huMvY0mZnqC97jQsEiL8mZipfR?=
 =?us-ascii?Q?OOs/wL99zFNKgLpKKwhnQXqQsuC724oRXHoqOeM/qZ+zTUoYzmYa5j5IrrXs?=
 =?us-ascii?Q?4znexPvbQ44Aj5lywfom/4wkXbCOxWtPWz7HlvsQCYtNaKMvnJkNzwny0CUP?=
 =?us-ascii?Q?VDESf4FW+O3Hyv1YiOLJi8UxPa6J5cXrR9+xRuKNpqOKCAFC5DUHoRcNWmtf?=
 =?us-ascii?Q?0f/6FZetAm/ZHUUBVq+Dx3ABKS7fMzEz70/wtWiou8xKsCQJJG/M/ZCDrEjh?=
 =?us-ascii?Q?fAmRlK2KRST6ySRfVeOFkfvt5SFSqMGbiymVCGsPw0vbt8l6o8JOjG26o0n1?=
 =?us-ascii?Q?JU40l+M7RqRRMy4hRg0QXzDFC07vrsgyYXbYV8eMBsGgH8Bhugfx+aClBQ8d?=
 =?us-ascii?Q?VQxF4kwNpR9xlXGBWex+WHtXuGuEP50Oyg2KWe1CGrAA8v7oM2h7UfKPpKXi?=
 =?us-ascii?Q?rO2cXaWv4+4h9a7JtR4kjewqv5gep1DtrnDYh6kTygqQJx8iHjCP6+bWrugB?=
 =?us-ascii?Q?zsRMyVBB3MHzp0+v0QaE1qGcwbv4aWWfeYa91jNfhusiLi+tI+ROObnkhuSo?=
 =?us-ascii?Q?jR2vM+bn/u/qFhllUDOQ3PA16IE+MFdPtX730noLN/EmO7ELr3AozpMOiBX9?=
 =?us-ascii?Q?T/+N3J2J8CyWNnYhW35S6ULh2YOvvdMi4dwb+yayuH3fMpM508dDpBTEVck4?=
 =?us-ascii?Q?S2ZFWoH0652IcmNRUkwU4W5D+O6Ow+jlgeN1yXqLC/7/zPHI/IBVoJnTibOK?=
 =?us-ascii?Q?HV8EO8+7+eHf2w8ey6SH+gtDjIsfXbMrK6YeE1jOPFsAIXSRWvMW1BQkrEMl?=
 =?us-ascii?Q?r1xcdon3TzTBMcVSqW9TG5weNy8HwG65AAOBql6v5yuJYGMEb6tOVmMww2dF?=
 =?us-ascii?Q?xfVKyCCVqi0fzHo5gTQbyTPpU1Ojh+++lB3SiNqvostt5jLQypAq6JeJdWEM?=
 =?us-ascii?Q?Lwwkz8cg1ZrFZ4Rp8+TmuUCX7IYLKiE=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11817754-76d2-4213-d493-08df60a58bfd
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 03:33:44.5978 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KhW95GgvpovV1WO15iK/uiS7nN6z3ud1yX7lz/tKZ94gNpoVqzyvgdA4XuZttrPAfbVJUqv1PWbOzLQ4gGdaJ6ZDDq8sjvtWQfKBzWEnoy4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0503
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

Commit b4b66e2f298e ("dm: core: use u32 instead of int for
dev_read_u32_default") made the out-of-line dev_read_u32_default()
return u32, but the inline version used when DM_DEV_READ_INLINE is
enabled, which is the default without OF_LIVE, still returns int.

A property holding a value with the top bit set then comes back as a
negative int, so a caller that checks the result for an error sees
one where there is none, and a caller that stores it in a 64-bit
type gets it sign-extended.

Return u32 here too, as dev_read_s32_default() already does for s32.

Fixes: f11c7ab94d2d ("dm: core: Add device-based 'read' functions to access DT")
Fixes: b4b66e2f298e ("dm: core: use u32 instead of int for dev_read_u32_default")
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
---
Changes in v2:
- Add Reviewed-by

 include/dm/read.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/dm/read.h b/include/dm/read.h
index 12dcde6645c..67bc74e7308 100644
--- a/include/dm/read.h
+++ b/include/dm/read.h
@@ -895,7 +895,7 @@ static inline int dev_read_u32(const struct udevice *dev,
 	return ofnode_read_u32(dev_ofnode(dev), propname, outp);
 }
 
-static inline int dev_read_u32_default(const struct udevice *dev,
+static inline u32 dev_read_u32_default(const struct udevice *dev,
 				       const char *propname, u32 def)
 {
 	return ofnode_read_u32_default(dev_ofnode(dev), propname, def);
-- 
2.43.0

