Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69279606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PeQDAh59;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SL7luvvj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 420D140DFA;
	Tue, 15 Dec 2026 16:37:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uQtaWW4Hj7iU; Tue, 15 Dec 2026 16:37:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A72940DDF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352657;
	b=V+FERzDLz5o/qJXfYvua26luK5OyLe43HE5hr/uoeI9vtY/rERsKwS4rDSUZViYsrZIE
	 Seh2HmbSHDKlrerRz6qTRO/3aBsPjL+4ovCoAYHkH7++5OwnXuGfAYeqvv5HfufwFn7d4
	 SXvcUkhcP6/yGF9Zc+fFiDQD/Y7YqJbC4shxa6+ioc+xSQD2/BRVoqXf6Ylbbrn1T3s1M
	 w7TKE585Tbw7E7CKb8R9kPSFd5W+iC7ll1JtYP6ZNwkrsiS8y2FysadQ8NqntIG1fX3u2
	 Tq+G7d2a8DfZN9pZNoTiQyPBS7vFIeZaNLFfg9N8dTlEZCPjCZPyeOEU4Sm8OCli6Ww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ROhE3csyIibNGK4WcjAXReJthNQZvFNZB8jTDsQzhd0=;
	b=MynsE/PpTeaI4n7l7Diy/VVLzXZMAs2S0DvoC63w2k0HwPxpGy+tO8jlA1bkpt3waOq8
	 usWtgLCfxibFbbfxBtlG8MWQKH84dklDNGKi8JNuzOpihhwgp8wCY0qzNg0r3hlxyDFmn
	 nwYvWY7cx7H9KgVYzE5/4/COt7EUEz0ZSl34CHw6tCkNYZrg4yroosSbdtLSc8r3LVVj7
	 tmuYq/5AMAWOq9NAa+gNK5D7naCZ27QeDFVhB3ugmc+9orTWuMRICcd8WjSUe7h10H7QJ
	 E+bciZVtvJWz9rySq9XoLdxUli601lIWBkVrLuBJTD18KInzTrKAn1oUEAvA4vspdhw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352657;
	bh=ROhE3csyIibNGK4WcjAXReJthNQZvFNZB8jTDsQzhd0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PeQDAh59o9lXphMHx67ssTbgA958f4XT8AlBJB5dQHnOlrP4Sct54BQU4PxxhwFhq
	 GGcDFtoV1l24/X7MU6sEgUTSj4seSgH/QDYwhHTXnqI+BozypOlNop0L2lffyIyWiP
	 OcU8BBaUAqExPxtf8SiQfzLrGYGnTzwVkrZhtP/ge6iWF/kCTQmipIBDBOe2kcHmAe
	 SsikGboQ+cdVxCSvTAv+iV5hZuttnBdRYPA6kj0k36pa3+WPvFY1V4eC2sEvoAg5Ib
	 QdH9cXOJjGTPgmPjmlB6MstH+pzbTxM1z1/7EDzSojET2SIQMSrWVgMlXa8FESnXKN
	 rFlmtJ20m7DOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A72940DDF;
	Tue, 15 Dec 2026 16:37:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F1D2D372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C7C9D60D5F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ro3tc2sV2Tfj for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:37:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 089C460D5C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=SL7luvvj
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 089C460D5C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A0137C07282;
 Tue, 15 Dec 2026 16:37:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DEF3A60080;
 Tue, 15 Dec 2026 16:37:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B953E103C1D34; Tue, 15 Dec 2026 17:37:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797352651; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=ROhE3csyIibNGK4WcjAXReJthNQZvFNZB8jTDsQzhd0=;
 b=SL7luvvjevri8tCrrm6AnlztsetNI5QttRVqS+LWzcVjnVEZgXQOfrhBXIbHqmlks70tSC
 bVI5ALCLePgfHRraYS5BwsBKiX3NKcKDn4fgVU5ABNT1+1KVaISX5rdOER3bFk2c5BgkQh
 zhnJXzpG7Esbr99ksW29k89tKak6YzdK9Eda3eH6ZJmvAXTn5uixBGyDmwEmiYw4JVRoHP
 EXeRicFtw13lVWxFtExmq5zUhf1eiYiWGWVU6td3Y2h4LMJcgFEoyYiurPj9O43UlD8+nk
 bkTbsuPsa3ZRI+i74Rm+aHt2yvw3A9il2OaMMrDaT0JLGoqtAKEsAoQrA896bA==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aaron Williams <awilliams@marvell.com>, u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>, sgoutham@marvell.com,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>, thomas.richard@bootlin.com,
 gregory.clement@bootlin.com
Subject: [PATCH v2 4/5] arm: octeontx2: map the CN10K DRAM as inner shareable
Date: Tue, 15 Dec 2026 17:37:12 +0100
Message-ID: <20261215163713.517731-5-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215163713.517731-1-maxime.chevallier@bootlin.com>
References: <20261215163713.517731-1-maxime.chevallier@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OcteonTX2 maps its DRAM as non-shareable. On CN10K, devices that do DMA
do not work with that mapping. It doesn't affect OcteonTX2 likely due to
the custom CPU core implementation, so let's only do that for CNxx SoCs.

Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 arch/arm/mach-octeontx2/cpu.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-octeontx2/cpu.c b/arch/arm/mach-octeontx2/cpu.c
index c1ccb292206..654cdab9341 100644
--- a/arch/arm/mach-octeontx2/cpu.c
+++ b/arch/arm/mach-octeontx2/cpu.c
@@ -54,13 +54,17 @@ void mem_map_fill(void)
 {
 	int banks = OTX2_MEM_MAP_USED;
 	u32 dram_start = CONFIG_TEXT_BASE;
+	u64 share = PTE_BLOCK_NON_SHARE;
+
+	if (cnxx_soc())
+		share = PTE_BLOCK_INNER_SHARE;
 
 	for (int i = 0; i < CONFIG_NR_DRAM_BANKS; i++) {
 		otx2_mem_map[banks].virt = dram_start;
 		otx2_mem_map[banks].phys = dram_start;
 		otx2_mem_map[banks].size = gd->ram_size;
 		otx2_mem_map[banks].attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) |
-					    PTE_BLOCK_NON_SHARE;
+					    share;
 		banks = banks + 1;
 	}
 
-- 
2.56.1

