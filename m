Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F22606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 06:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cdbEM/zt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4CU6fIb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DFED380D62;
	Sun, 13 Dec 2026 06:51:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rv4mJxX-RX5A; Sun, 13 Dec 2026 06:51:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3B61280C5D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797144711;
	b=Be8AYRZDw0Yt/dDL7EH5kxHVBo/fwDMfogzjph9boz52vsWWaaEmJCQhSf9F4DoKbznz
	 EUb+Mcd33aBUG9k26ED8Be3WHqEIsJyiERW3S6ucwPxM1n/i8X4+yO08LUTJQOBWaqu3X
	 6aK6/8HDKiKJyGheBUcjPJYLMaciRSDIFK9J4qR5N11YB6b9Y3K/NgnrNAm+1iQjSZBi0
	 8KofFmDykEgFf0CSd4zRqfM0Ls7w3xClIzFEV4bBqZ8IU6EaaecgiGiat2/4zXDhDIik7
	 YnQkxcY4+zg9AwYvQIYz54VEJjWhORIsAFXUVFgSLCqYbzT9ht+/sttOtcynP/yzPgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797144711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=o0YudMiM8eQ+Zn+7PisvACap0Hyxg+CLGioHpqTcYhc=;
	b=NGPWfQaDAoi5eKHNl3Wv5QV/d3aNHzmTPgvIKrjX4nb/5dtbY/Xv2r4fvLhJS5R4ANn6
	 Cnnl3p+XuuPJ6ibIgf9XDcuzx9m26dQSii/8/V3kONwAXpdJiCgWzHDtFfFqBVC5gekOk
	 S/mNvWkeK7/fe1QYkVQhtOfkPSgaf0ysEr00zaBx7YtZ52JOYT7pxdX+B2HykZM4Yg+mS
	 x/AgMP5Y0LpST5wSAEGVLjgZTlLSY4lSuq0kGelSnk1b1g4fhyPPW71N1n4vk+LD8WVb2
	 LH0fdoAoSPevv803RtwLSnrSC6IGi7p+NpA/gnJdC6nvcPKHFUjHCrLO4dDVJHci/iw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797144711;
	bh=o0YudMiM8eQ+Zn+7PisvACap0Hyxg+CLGioHpqTcYhc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cdbEM/ztnaa5+7QIsYGttj1rUyI5vGhocpkJjsEANTyEZoO/iwMbZN3LFINUDbegX
	 FBlMCM/ZHUsJrNLgrPZoN541mABkWyILoMMbsL+NRovT9TT8WnERLpJAzZYt1694YN
	 KG0BqiisPxyeAUj7fdhAPG/3iDplgjT4ksl2iobC6wMGDx64buVEUR+7frfPkRnEGf
	 KRjVyL3FqllVkCgYF1OrwcySmgQgoXOh8fTQm92jjdZxn/sBApp6mEgrOpAOVgz8Rx
	 Ji8VO8aQK1G48bB/UUpV/PbduliYh6KKup2GeARgdd9ADfCAZsYaxeHuPjuBuXtsjD
	 ZAe8UnLOuEs1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B61280C5D;
	Sun, 13 Dec 2026 06:51:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A7602DF
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 06:51:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4030E406FE
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 06:51:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id msZBLVa3kHfM for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 06:51:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7FE54406E4
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=n4CU6fIb
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7FE54406E4
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 06:51:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 72640600FC;
 Sun, 13 Dec 2026 06:51:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775BE1F00936;
 Sun, 13 Dec 2026 06:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797144706;
 bh=o0YudMiM8eQ+Zn+7PisvACap0Hyxg+CLGioHpqTcYhc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=n4CU6fIbT40gLwOB8lz5QZ1SvSO8Sb5ua7LIPfIZwQtQifBAQLJsEOlC9abPzzQxC
 67lMVkWFaR40NpD92VchgxM3t3eoFPwNp6dleWN5ggkfTqG47BeppmaYCPNOyzoelB
 DIxHz+32PaapwhaSJJ10V+vGEEEUH7D4HDFY1bKOCvIVsax2hccj3z3sbJc9u1IwKW
 UhRqTuIAoA1wVAt8Jmas5uofee6uQ3O6UVP+rKbqqUfKm8gwPEjERmqA6fnnyBH+a8
 q9J+K3gltgYLeLZRtInq2ZIJ9mwqnWqJE8m5vOAb2JrXvaVqjTr4IGeH+Q3ZlsctSM
 uYD+vJbo3Z4CQ==
From: Yixun Lan <dlan@kernel.org>
Date: Sun, 13 Dec 2026 06:51:25 +0000
Subject: [PATCH 1/2] mmc: spacemit: configure tx clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-05-spacemit-sdhci-misc-fix-v1-1-2b5a5cf58389@kernel.org>
References: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
In-Reply-To: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: E Shattow <e@freeshell.de>, Anand Moon <linux.amoon@gmail.com>, 
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 Dave Klotz <DaveWK225@protonmail.com>, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1489; i=dlan@kernel.org;
 h=from:subject:message-id; bh=Uhj1ONzctUYAlt56L9nXP13LPSjebFSodtaAgg/aVuA=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrHkBzgZAMNElCxB7lZdeoXjZjikA+IzNhr9yqP
 H5rX2zYOKyJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCax5AcxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+1xYxAAjOzpzDnC4+t7l/2XB7QlR/mGgahU4TpbUxE82RuDdmK4guKqVtXFW
 K0Y4JMBV0ttQxw7ukXp17gx9KxILNgcGbFC7yS02k8IdKqDqLXV89atjci3V9X4VTJhvRy/nDKl
 HCziwTsFK7fgQk4pq0eSRgOGkU3RvQ5f+W/EIa9V2eUzsuAYA9Pgp/FtLb0i9rGT83eWy0ZTPRO
 nrn+BiGTGmAWTMLDlxGEw6Hi3ovXl3Z1SyXoMJM6RdlFBtjXERxq2/VPAH3XVYemAZF/zQLJETR
 fmtvMA6hQ2YRc87aYt6N8wQ5310Rlm0HUv7mwBT5JAyYS9cBJYVpUVkYiTeCTi6wmJABmtUCvxy
 exow6jCeUqaxYs/UwZ9F83xJUHZk56w2Mu8ZzHe5uxneYNZ8XALIdAm4PSLp+8OLtBaOicSBxff
 x50TXl+MY3Yda2Lwufo27exJ0le4A7ZE7twIhRkQsyy+kN1qWD21worSqsdLDXem0W/YNxn/8yc
 GqfIfz4GHXQLH9dFhhZRyDSbE7lbZzktBQb1yk4oGaqPKqCL1JSR/s1aVPXS+k4fRZFa/YCJbqe
 08MPJ/Z+9DX/JQI7mNL+nsakHDfUB9r65ILFcpKMc5Y78Vb3zFmwmxbwt8idt0KToBaSs18R9ui
 RSqReBoD6vmARUzgCoPxRUJRR7BvVs=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The two MMC modes - MMC_HS_52 and MMC_DDR_52, which also need to
configure TX config register.

Signed-off-by: Yixun Lan <dlan@kernel.org>

---
I wasn't able to test on real MMC device due to limited availability
of hardware. But in theory, it matches the controller's capability,
it also align with kernel side code.
---
 drivers/mmc/spacemit_sdhci.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
index fdedb9a301a..089f7c1919d 100644
--- a/drivers/mmc/spacemit_sdhci.c
+++ b/drivers/mmc/spacemit_sdhci.c
@@ -336,19 +336,15 @@ static void spacemit_sdhci_set_control_reg(struct sdhci_host *host)
 
 	/*
 	 * Set TX_INT_CLK_SEL to guarantee hold time at default speed,
-	 * HS, SDR12/SDR25/SDR50 modes. See SDHC_TX_CFG_REG (0x11c).
+	 * From MMC_LEGACY to SDR50 modes. See SDHC_TX_CFG_REG (0x11c).
 	 */
 	reg = sdhci_readl(host, SPACEMIT_SDHC_TX_CFG_REG);
-	if (mmc->selected_mode == MMC_LEGACY ||
-	    mmc->selected_mode == MMC_HS ||
-	    mmc->selected_mode == SD_HS ||
-	    mmc->selected_mode == UHS_SDR12 ||
-	    mmc->selected_mode == UHS_SDR25 ||
-	    mmc->selected_mode == UHS_SDR50) {
+
+	if (mmc->selected_mode <= UHS_SDR50)
 		reg |= SDHC_TX_INT_CLK_SEL;
-	} else {
+	else
 		reg &= ~SDHC_TX_INT_CLK_SEL;
-	}
+
 	sdhci_writel(host, reg, SPACEMIT_SDHC_TX_CFG_REG);
 
 	/* Set pinctrl state based on selected timing mode */

-- 
2.56.0

