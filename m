Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C39606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 07:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=daX3OT+a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqBAjTqJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A46360A86;
	Wed, 23 Dec 2026 07:54:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VUX8pujmCkdh; Wed, 23 Dec 2026 07:54:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4067D6073D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798012452;
	b=ZZUJQExkdq35MNvANw/kQL+bgfopOmmfyioSLmT6oA0VQ8b8KQU0gj/8lS7fKv9utSvh
	 FocLjJAvwskdQ/3w8D71PFqhO+4cAl7lIKAzZJXQukZw1OUYjeNV6MdKZxyqNMkOThU55
	 gLhlMYBhfcfRw3dgR65Nrn5lQ/OiWdE72judWJDAwJDeDxenwCRlJ0+ImXJ44qKEeNGML
	 o6wWgOdxaGlaRZfdMqLuvlnwb7hbRMuSYtj44B4bp8UyHxBQTrRz7WmmGdIsk/ir5Mty4
	 KJR/xTdNprnxuJXZhyLK1USk+I4+tAN7sMfa1SITMSWuYd42AsoLvTTIB92FhzECyhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HS9BZtv8I+QNNwTa8qckHBVwp1yQkmU61pfI6E41u4Y=;
	b=jtEKfAL4w0BHKnzmhHM7Bc0+a53xsrE/4cDITGzMf8PCdnOWw4SkivHqrj5WqANDk+6s
	 UDMiotYHr5HAYLkxlx+i30efc7IGBc1kI34lQN+bll6V/2EMM1SWcobkGzI8ai0WFYxbs
	 54Zd0j25cK/bY8eiIkXWfTcZZrNo22KqhL9VWnYyEC3a2W6q9BZEs2/xFHCW1WyerUIfN
	 Xc+M8Qzb22nvId+E1dtCOouAO8LAHEmOvon7rs5DmQ7lcIhsRLv/7PiiJ2Z9kVJ5/mRgq
	 4cdu93oqD2wdkweGwbcAzSNDwFsKPMeMAZZMHwYr7+hY7MZ+PuvpWTmtCNVFIimkcVQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798012452;
	bh=HS9BZtv8I+QNNwTa8qckHBVwp1yQkmU61pfI6E41u4Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=daX3OT+a6wiDJKdQDe8pF9zo26z4dcT17r1hSbWnUIiwt7iDAfRxx/CgvElhAYL+u
	 a0ZDTV7pffuR/voYs2SVUIRfNkWyzwzvqG/L/9rddtdDVmzPLytl9jKDo3Ef8EG25a
	 g82opda4sWElyTJal5pcgXqtlZqkDSc1EYmrBxoFOcCMWFFAYxYWQCG9M0Khb677qi
	 7GGpPOF8Ha37dnqONyqrTtQNLWLL4MJU9mW7KiNeGrYoBcLQm2VGffAgOwZFP0nvxJ
	 EmvSWc8fzi4HHF1baLK9stx4i13wFws8CUAo30v+pcT2N6zjxDKvD50DQ5eWLjcq/o
	 iJjEZZj57HRkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4067D6073D;
	Wed, 23 Dec 2026 07:54:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A9B22F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8B6DE405B1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HyqcnVKsycmk for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 07:54:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 42D5340528
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=lqBAjTqJ
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 42D5340528
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9E2EA61949;
 Wed, 23 Dec 2026 07:54:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91E61F000D9;
 Wed, 23 Dec 2026 07:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798012447;
 bh=HS9BZtv8I+QNNwTa8qckHBVwp1yQkmU61pfI6E41u4Y=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=lqBAjTqJc9ebYE8E5qQ8kiNYP0dHr1pSLAkthVQK7fuHi1DHXFQmI3rXetFnt3Ool
 a0ko5Fh2pPBFN6DSRj1Z98ReGX/8oGuuL8mus2/xKQWAXgwyrkgvM3MJsOWjhSI9Y9
 IKY36CQxnyK/B2DHDBfBac1yvzwmtXnHL2Mt3S1hCqHLfubvM9n9QbAj2GmtUGT9oI
 MZjFmVplr7i7b9zWOEv0JAzYRTyR/k2N/jT8RWLX9PdJHpKbaElLR6yGDwS1PMspSm
 X9PuWzExzn3el/bMDAhQewwa8dSkjSjjauoFqX76zmPULqwUx0TUW451zQ0RueSzTP
 9uJqEeIns8iaA==
From: Yixun Lan <dlan@kernel.org>
Date: Wed, 23 Dec 2026 15:53:39 +0800
Subject: [PATCH v2 1/2] mmc: spacemit: configure tx clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-05-spacemit-sdhci-misc-fix-v2-1-613bedf1a101@kernel.org>
References: <20261223-05-spacemit-sdhci-misc-fix-v2-0-613bedf1a101@kernel.org>
In-Reply-To: <20261223-05-spacemit-sdhci-misc-fix-v2-0-613bedf1a101@kernel.org>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: E Shattow <e@freeshell.de>, Anand Moon <linux.amoon@gmail.com>, 
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 Dave Klotz <DaveWK225@protonmail.com>, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1489; i=dlan@kernel.org;
 h=from:subject:message-id; bh=j08dEBk0UNrRuRlH/hStGR4WjkkSUucpy33tnkNx1W0=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrK34QNYb/qjKXG4LeXpKcnS3hr7mSzOL7iaToT
 IavqZi73A+JAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCayt+EBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+1izA/9EOr7JETyUbBvI74POZp+X1rrI+QPHt+oKdAqLUUcRcvh/JjYMGIb2
 a5RAb2fjXTfHEgCP1JQRomN4BdLS+wAxacI+y9ge8mAfejsLwg9moBLla4rq094h8kbm7fdbp0p
 OAC5Zdb4ZXLa0v441T6XRej9OlH87xV0A8Q2XLRqUaL4yOw2jn9eYhLrqMlxl8VvtGVTU+GaVyt
 CNd8x0DuxHtnDKDV2OTwXnV8kmC+rK4HvZEaDPeVSLjEm3iupPgbtPvwCy+O+/lyGK3O4z5BxMH
 Gg6VVpzNM9OtI6+kqjRIY9EeHiw5hYYgU+Tu3l8+4PIcCVrWwPyAzjv5NQkj5cByUmWY5gDOJGH
 WJpLI41LTkr+EMZlTKbe6oMaRxEdb5PdBtr+Kxdg/c0TK0hIc5pK5EhLgOCq6JNzvo95zMdaO/q
 PwZvs31xSXpGqOjX1+7VbaUnVJNNKcY4fwiRoR+2hA54pPSHiWCcsOIdwARpM4GfWDnQedpxEYk
 YqtzXhmLW4a35dITawp0q60Zp4GS0BU1wdAR4KcSGKmPf9VWya/87DghjqTNcxosUQcddbHZW7i
 Xh79GJgLzY5F+DDjdwwHUyMQq14/c/7qsPmc5U+NpQzKVmrl7ZQbauv7O28j5Tl6Jx6WaqSAlgg
 /EzlLKe4Y4Fjxc9scmKG9R28cMePNg=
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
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
2.56.1

