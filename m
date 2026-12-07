Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28638606A321
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Gj+fwbYg;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=u8Ufoa6M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99326408FA;
	Mon,  7 Dec 2026 13:15:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BRYNGjM3SSvr; Mon,  7 Dec 2026 13:15:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B814E408EA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649352;
	b=S+jvCtUt1SVU8d/Kc4fH/SXbvY41IzfC4QYGZJOY1oDfQ+7Bo259P5K2J39ycDT6ERIl
	 20ySsCVOvlDeS6M/H3q4NsFqbZyhtexlfoomjqMYvtFHHozBVhIANlr2orkoLtmWMLKR4
	 G8aRYgDp2Z/uC+iKJGxzcXWCdlIfNc+tlyWF1z/884x2p7LPd8kHE1jEHVrY0mINaZgsR
	 r5hlA/Sr55YTluAttqS9Q8mS+L56vm9VN+CPGDe4+hjgRs1iC+A9e1Ztmh5MlJVyS7VVy
	 HH1Nglv0gTjYj0dNgA686PpgCzwCYScf2OB1k+RcwMrXJz8COJpiX4TDQlBA53UDc5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649352;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ixu2mriOSqN7Vu4tAe6Ruymm9Uuv2Gss/VpKr2KNNAs=;
	b=jIDangUGl7hFTblDh9BquREhRsP57Ep/z6zKeDPbBonP11GEIJZhgiEUpEQQfsxOwvaY
	 zdAR2gVRBsL0Flei7+vmJUUY7OGsMU72X2fzOfdPNrGcp7dD8MBbAbeZqWXnkK+QqB+0b
	 RFJOJh8bmLDJ0y163sdfSVPj0PiDtCY8TOJELKH6kbCyDR/Ejd9Fm7+YznL+nwOKryUA+
	 d/FdHCHPMh3vJZp7HNr9tborCc2UsMfVgVq6q/LDY+gX6Pfo0vtbDEvdXjMNf6mxHY842
	 6xDmfTL38gHQF/x/paTfc4+0N54DCz/4LdNM+gy59MVy8JCNPDKiY9dYRVIiul4KZaA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=u8Ufoa6M;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649352;
	bh=Ixu2mriOSqN7Vu4tAe6Ruymm9Uuv2Gss/VpKr2KNNAs=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gj+fwbYgaarrn89eD8tguVFL9YiInnTxmfRdb309fHzJp8FPz+MlX+z0T9bWCncjP
	 ZWogf3diPxvGJ6iHI4WzlpODpf5s9YIp/Iw0vSYdCGW7vPTYMqV345psZFr/YWvaUs
	 gkK+1/shcmCL3WBUHdtPSvjzj8T4iMrtKKIe/FST42YPwZ2DGOmFgP9cpSc17fLQA/
	 smDBLZBmixEMJvVIkz9OLgn+p0ZiMMKX8FBR31Y2nyIeFZoiviraN1xSZ7VzVtugtr
	 Nc08tFczUks/3qpZCFLY/sZBaA/VoOAK65um2uhk23OBGCVis7iRMkZt/zvFplhsDM
	 pOoKrW2t9VDlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B814E408EA;
	Mon,  7 Dec 2026 13:15:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DB8595F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 300E340692
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RMAAw35qs8Il for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 10:16:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E30F4069B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.153.233
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.153.233;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=7944e803c=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=u8Ufoa6M
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7E30F4069B
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1796638604; x=1828174604;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RmyEp2U6xqg6+RN2Uw8tjPaJinuBn+BLk5A+393ZfGw=;
 b=u8Ufoa6MCoKT4jdvx6hrsBPjIKQmrRlcuta6FitwUR/pzqsq1ElFcynf
 c9sTL8XG/P3lAAWv8xco9HbZUVnUp6TtOJTPq8eMqNAF5hMa6PTzpVhtl
 b6lWnbe8QctLrd6t+s8rWxbsUXp/j5R8g1srZl9Qj7PD26NPkIWnAkzj5
 U8Hb++PPhlLITE52suYuGhoZ1bxtiIZu/5Bpd1FPWaHB7+LF/5B2N4phK
 bM9VTn/7xta7Cp7P2GqLJ54Irwnn+i3Nn0JONNC65pKf5i2T51xQqSNyI
 45zbmJP5GNOOpEpV3hSLKJi5Iz90BGaVt4J4xrJK23QR0sZ5/8R3wIC2Q A==;
X-CSE-ConnectionGUID: 9bfb3eHQQUGgyj2QLSnBFA==
X-CSE-MsgGUID: TpqV59AvT+KAZ3AG2Azwpg==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; d="scan'208";a="298961471"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 03:15:41 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 03:15:31 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 03:15:30 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Tim Ouyang" <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, Yao Zi
 <me@ziyao.cc>, <jamie.gibbons@microchip.com>
Subject: [PATCH 3/6] board: microchip: mpfs_generic: add system controller
 config ifdefs
Date: Mon, 7 Dec 2026 10:22:44 +0000
Message-ID: <20261207102247.66878-4-jamie.gibbons@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207102247.66878-1-jamie.gibbons@microchip.com>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add system controller config ifdefs to ensure these sections of
code only run when the correct configs necessary are enabled. This
avoids any errors if these configs are not enabled.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
---
 board/microchip/mpfs_generic/mpfs_generic.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/board/microchip/mpfs_generic/mpfs_generic.c b/board/microchip/mpfs_generic/mpfs_generic.c
index df57d795d67..a009e6c822b 100644
--- a/board/microchip/mpfs_generic/mpfs_generic.c
+++ b/board/microchip/mpfs_generic/mpfs_generic.c
@@ -18,8 +18,10 @@ DECLARE_GLOBAL_DATA_PTR;
 #define MPFS_SYSREG_SOFT_RESET	((unsigned int *)0x20002088)
 #define PERIPH_RESET_VALUE		0x1e8u
 
+#if IS_ENABLED(CONFIG_MPFS_SYSCONTROLLER)
 static unsigned char mac_addr[6];
 static bool mac_addr_valid;
+#endif
 
 #if defined(CONFIG_MULTI_DTB_FIT)
 int board_fit_config_name_match(const char *name)
@@ -113,6 +115,7 @@ int board_early_init_f(void)
 
 int board_late_init(void)
 {
+#if IS_ENABLED(CONFIG_MPFS_SYSCONTROLLER)
 	u32 ret;
 	int node;
 	int idx;
@@ -203,12 +206,14 @@ int board_late_init(void)
 
 out:
 	mpfs_syscontroller_process_dtbo(sys_serv_priv);
+#endif
 
 	return 0;
 }
 
 int ft_board_setup(void *blob, struct bd_info *bd)
 {
+#if IS_ENABLED(CONFIG_MPFS_SYSCONTROLLER)
 	u32 ret;
 	int node;
 
@@ -234,6 +239,7 @@ int ft_board_setup(void *blob, struct bd_info *bd)
 			return -ENODEV;
 		}
 	}
+#endif
 
 	return 0;
 }
-- 
2.43.0

