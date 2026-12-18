Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E190F606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KemdlTfm;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eMKyqLxh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC0D882309;
	Fri, 18 Dec 2026 13:49:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NRQSd51P15Fp; Fri, 18 Dec 2026 13:49:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EFF6E822BF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797601754;
	b=oCZQ2/PbKGOktgmW2tgcL60xjiuivgZt38lA/wFjQgGc98gftkkBKFbM3yC/D0/os6QW
	 V4bWfxI1SLhmuT97bneOuf5ZsqTLWz9KmLeVkMu514pW8tOzmVQnfemaatvtmPDsMfN7k
	 BbVqaxxjVoCBJO5Zw5dJm9urRbFntiM2+33T9jOXDW/jQsAx9pwhVh45B1TqAY6Mu7vVy
	 SPvDsdJ2Pyb4eMvlaoi69DGdWwuk5BYLhNHlUIgpCQFTw9LDuxbSkPFL+7byqBCPwIzbk
	 OEhLXIl+ZJgSaGn/H1Eg3iDuyRztrVbncUvveu2JrFn42R23hihy5Cy9DYOIyyMHEiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601754;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cb/gU5AjvpAteU/M6NXXhZ6MmhwMLUDTlK0b8aDds2o=;
	b=coz8f+bVjJTSDMaRLhtUpVkT1iw4iBxs4jaFsSLUCi0PtNuyTg8LgRIDavphgn8y3Wlf
	 cboOvV/13R6Klbc/NsB98TBLaed7spcd9WGgtjbDmGpp68SXda4tCu3o5vCM3FOpdVTT/
	 cQJJvQtCFYaUwS6LTa51pwfEC9RJXWdQLN90sGA1wfUSuSt9WiW5VqXF1rjExnknaILXz
	 HRBkjMZLu87PeFBsfD7yo/G8uZ0IFxq6Ymrr8svp+9/NsdKYuHydrr5au7euJ/qImyu9q
	 nE8QCgr34h3hxfiVbE5SnfUp1IRxXGUGCVYfC8qPlxqNLIhIo0BVWyEZNIVEDd7vi2w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eMKyqLxh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797601754;
	bh=cb/gU5AjvpAteU/M6NXXhZ6MmhwMLUDTlK0b8aDds2o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KemdlTfmbwcBqr89Ox+38bMg7tFcE7Vl2ciVfAG17/T/rO1LJ9BhOS8wYdPyQ/LC9
	 T4uHaR5G7FLgqMQBf0KJa/a+8490eKWegS9uA8duZR7JzLr9OFZWzXdGzIXXjweDjo
	 OVOGf2oP+HsorHcv6gI9ZVN04ELUmyY98yzitg0IOkRDoAjVhjsYBeIFz0eT18IXZi
	 1ebbcZpib/CQ/zQIwAK0QIVsZhIQndVTJDzsK7eg2j60HYHDqdIOQhTyamI5Z2hL+1
	 lEd2551tJ9BE4mDSSuZNbAwu+oqCN5jqcUBh5JSREKO9++v9OTt86o/nKuZ9qigVN3
	 9uGr0if8zB97g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EFF6E822BF;
	Fri, 18 Dec 2026 13:49:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 98D75475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8B060822C0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GDJK3Kd4myvJ for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9C4A82204
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=148.251.105.195
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.251.105.195;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=eMKyqLxh
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A9C4A82204
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797601746;
 bh=nQtQkhqq8DrdEpepGLF40rt6ATLDyVjprCzPKMRW+UQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=eMKyqLxhuZK2IS9YzoGVBWNAPJyyC4KtfvrunBchzTWdnP9EHQ/7Uhe6rAwspqByW
 cSCg3hRDxzXl5Or+S7RwVP1/hgukQ31rFYLkImswxvHb9lCZVdLibuNVTWGwW/o5ej
 kTd31c6oF6TU+vk6G71OcQuIesVSi3ZAQfNT1EgZdLJakgZpAdlospaim9JeB6nSjW
 Dgj7tHu/54RaBmdeEzSb3NrYe4n8CUogm9hg7vc9istFtonBJeEctEwGqGwOrSq0v3
 LTC7HIUJtsUamTAjoYJkXLyzoZixoLxH7nSCd14QOxuOj1u4V2kPnbTudY2CYkgkNp
 kXunoshvr4hQQ==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 9E79117E1285;
 Fri, 18 Dec 2026 14:49:05 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Fri, 18 Dec 2026 14:48:52 +0100
Subject: [PATCH v2 2/4] clk: mediatek: add support for mux with set/clr/upd
 and FENC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mt8196-clk-v2-2-1b17d6d19586@collabora.com>
References: <20261218-mt8196-clk-v2-0-1b17d6d19586@collabora.com>
In-Reply-To: <20261218-mt8196-clk-v2-0-1b17d6d19586@collabora.com>
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 "irving.ch.lin" <irving-ch.lin@mediatek.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3611;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=nQtQkhqq8DrdEpepGLF40rt6ATLDyVjprCzPKMRW+UQ=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrJTnPukWfIIa3UNZvI2ys33OHeVrF1v3eogGJ2
 2aNOi3PzWWJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayU5zwAKCRDT67WWa7mR
 lkh8D/40ZfFqHfNY1S5sKXiWOahGvjSZeQlzIldllyV3Y+kTVl4HEX1Zd49F62UtqtgbGbwSqHQ
 IvxPxMsT5vrKtfH38cne5Y6YLRAIZ+RxMoRUGqAIvDhZn4scWXOgNlZpCVzqRvaSwUHVSeOlMFu
 Mph0POcDysYhw6gYqvRUl2NYkkRRMKvq3gloU0HIRul/QZ2aS24vx8yceIVLtdO6RD/Kdwwq9z+
 gJBemUhDJJp9OF10znaPPAS0HnjBdcevv9nreXc+N31V/DIBdeBqPXJ1rDpQ7zY/5WVIAkDLoSs
 7esRET45nHCu39Qo9s9uyiDzqt5/3l8KwGd6P9jZODLps2PmClsKrd9KviXejuTUCh/zNxR3Rn5
 +miJrGbpf1WhrcpxzYdJ6xg4h32p9gj7OnoTyfiivZkx7tDgyqeu2s8MebRH1YL+jrPJT1TvHE9
 HQ2x9g+dUMXj/gZfo6gGZhp6nQZDeezKa5wFE0B2Dsm5AeloQe8GQrw7tDvD184QhdbLcQtx8Fg
 daYd5hzrFKyDMYWwhMEjXzOr347LpVmAhdWMnnUcqyis/WrWHGV54TYidxr17YI4Zm6XxR2VY92
 HiZ0feFJIWYR1FceD2m5U4Ua1IxUVAqWMZQcJ/+6nvesJvlt9qGEEMtrxzYR/PXutaCkMzBmTA+
 GSEMGJ0HLGjjhWQ==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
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

MT8196 uses set/clr/upd registers for mux enable/disable control, along
with a FENC bit to check the status. Add support for the FENC status
logic to the mux enable operation, as well as a new
MUX_FENC_CLR_SET_UPD_FLAGS() macro for defining such mux entries.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/clk/mediatek/clk-mtk.c |  9 +++++++++
 drivers/clk/mediatek/clk-mtk.h | 21 +++++++++++++++++----
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 06eeadea460..04186ae0d63 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -14,6 +14,7 @@
 #include <linux/bitops.h>
 #include <linux/delay.h>
 #include <linux/err.h>
+#include <linux/iopoll.h>
 #include <linux/string.h>
 
 #include "clk-mtk.h"
@@ -36,6 +37,8 @@
 #define SCP_AXICK_DCM_DIS_EN		BIT(0)
 #define SCP_AXICK_26M_SEL_EN		BIT(4)
 
+#define MTK_WAIT_FENC_DONE_US		30
+
 static bool mtk_clk_tree_type_is_provider(enum mtk_clk_tree_type type)
 {
 	return type != MTK_CLK_TREE_NONE && type < MTK_CLK_TREE_NUM_TYPES;
@@ -897,6 +900,12 @@ static int mtk_clk_mux_enable(void __iomem *base,
 		       base + CLK_SCP_CFG1);
 	}
 
+	if (mux->flags & CLK_MUX_FENC) {
+		return readl_poll_sleep_timeout(base + mux->fenc_sta_mon_ofs,
+						val, val & BIT(mux->fenc_shift),
+						1, MTK_WAIT_FENC_DONE_US);
+	}
+
 	return 0;
 }
 
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 2053b7a2245..2a4333ca6a8 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -19,6 +19,7 @@
 
 #define CLK_MUX_DOMAIN_SCPSYS		BIT(0)
 #define CLK_MUX_SETCLR_UPD		BIT(1)
+#define CLK_MUX_FENC			BIT(2)
 
 #define CLK_GATE_SETCLR			BIT(0)
 #define CLK_GATE_SETCLR_INV		BIT(1)
@@ -155,10 +156,12 @@ struct mtk_composite {
 	u32 mux_set_reg;
 	u32 mux_clr_reg;
 	u32 upd_reg;
+	u32 fenc_sta_mon_ofs;
 	u32 gate_reg;
 	u32 mux_mask;
 	signed char mux_shift;
 	signed char upd_shift;
+	signed char fenc_shift;
 	signed char gate_shift;
 	signed char num_parents;
 	u16 flags;
@@ -193,24 +196,34 @@ struct mtk_composite {
 #define MUX(_id, _parents, _reg, _shift, _width)			\
 	MUX_FLAGS(_id, _parents, _reg, _shift, _width, 0)
 
-#define MUX_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs, _mux_set_ofs,\
+#define MUX_FENC_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs, _mux_set_ofs,\
 			_mux_clr_ofs, _shift, _width, _gate,		\
-			_upd_ofs, _upd, _flags) {			\
+			_upd_ofs, _upd, _fenc_sta_mon_ofs, _fenc_shift,	\
+			_flags) {					\
 		.id = _id,						\
 		.mux_reg = _mux_ofs,					\
-		.mux_set_reg = _mux_set_ofs,			\
-		.mux_clr_reg = _mux_clr_ofs,			\
+		.mux_set_reg = _mux_set_ofs,				\
+		.mux_clr_reg = _mux_clr_ofs,				\
 		.upd_reg = _upd_ofs,					\
 		.upd_shift = _upd,					\
 		.mux_shift = _shift,					\
 		.mux_mask = BIT(_width) - 1,				\
 		.gate_reg = _mux_ofs,					\
 		.gate_shift = _gate,					\
+		.fenc_sta_mon_ofs = _fenc_sta_mon_ofs,			\
+		.fenc_shift = _fenc_shift,				\
 		.parent = _parents,					\
 		.num_parents = ARRAY_SIZE(_parents),			\
 		.flags = _flags,					\
 	}
 
+#define MUX_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs, _mux_set_ofs,	\
+			_mux_clr_ofs, _shift, _width, _gate,		\
+			_upd_ofs, _upd, _flags)				\
+	MUX_FENC_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs, _mux_set_ofs,\
+			_mux_clr_ofs, _shift, _width, _gate,		\
+			_upd_ofs, _upd, 0, 0, _flags)
+
 struct mtk_gate_regs {
 	u32 sta_ofs;
 	u32 clr_ofs;

-- 
2.53.0

