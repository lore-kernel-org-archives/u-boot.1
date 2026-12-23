Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF69606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 07:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ApRPQj56;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh9youdC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B56CE40528;
	Wed, 23 Dec 2026 07:54:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A5F0oZeH0fzT; Wed, 23 Dec 2026 07:54:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EDB85405B1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798012456;
	b=esbY3rZ+ktsIiiGyGrUzj6mvhdukXL3OVzXl0SnAFuuDZqI9+ODIP0dng/5m/t4+4fq+
	 BO8OtxlPQ7f8rv9QEvR/kesuYweNPgCYIFaUtBITCU4CWa3EMhwd7l8un2qKAHjW8oLdF
	 x2HrsRJ+dwpX2Sd7De8piqmmtl2XuO8SYD2tbatXXpwVd+GtAsOINl8h/K38I3r8iJv0y
	 eW//gn3Pgmh80OjIfDZp2w1zqWrx9AenWn2t5u1LUD8WDBLhUKdYy7AiOCI0GRYjpAqMp
	 VLbLK7JFdjgFfYLOFSghpL9BhDY8B+PqPstyyy89J7OGm0Qn94nEK1DiahtX7xy1YaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012456;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xtlKgOYcbpdAmLQv9WPBCG0dAIQRzANgWE9+kyw1ZnQ=;
	b=gMbdBLd1k29hpXd8IPjP0Mt8HtkkTwikmWW8ee3m9tsF1CDhQq+iTOwyu3FbRiECsSIX
	 i1E2qfD2obze863l6Ic8r58dchPGi6f8A/85gt+6yQaJEU14N05sBowYhkfsU7dPjQQyN
	 VpZQ9jpCZ4gScjkfyPiMGbV0ZvYV8EQT3ZMF2p6R7C2ciUh0NdBpHAxjDyU3skXDiq42x
	 X7GdJz7TRC6Wf5VEknWOWFZ9haX/iM77nwoC6kcDTzB2/sU5Sb+KANPqnNTYYXhQnr34h
	 /yfolpXrQ4JpMUZz1H9mUv8+Pxjm4csUSsSstLrxP41aVl+ZP7SDwU+i4An5o5Y++cQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798012456;
	bh=xtlKgOYcbpdAmLQv9WPBCG0dAIQRzANgWE9+kyw1ZnQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ApRPQj56m4fFbDptcy7WbCgEGGZ3ZxLOyl/gYFD/PzX1s/6N99VyCDSq+LRvGQAC0
	 WD9Bh2lNUkaddkGTgkxZiDF+HSWbggnLk9Q85eJrqgsgNGbbyZPeFMeOwMIHX3AWJw
	 USNBdxiIbbKpN5XPITD5NHkI5oRty0EI11AwZPBsJ78A9RohKN6YZChhKNzPJLJ0cF
	 ft1CEYVSg0Ezz2bAYvDYCmpgqVg0SfH3Ve5K1ZhDzl83zRWa4stvLd0wSxML2xgoKV
	 QG/CkJaLGffXLZDsst4de9BaUim2TLBqFhUJ4sprwHpA3m7hbdf0Qwa5pmWBJ6/lVf
	 ZiAnOkCBiK+eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EDB85405B1;
	Wed, 23 Dec 2026 07:54:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E2D3D345
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C90F0402C3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Gtndw6X51BT for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 07:54:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C03E1402BE
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Nh9youdC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C03E1402BE
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 41C0D61CE4;
 Wed, 23 Dec 2026 07:54:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28B2B1F000D9;
 Wed, 23 Dec 2026 07:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798012452;
 bh=xtlKgOYcbpdAmLQv9WPBCG0dAIQRzANgWE9+kyw1ZnQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=Nh9youdCO9L6T53T9hVzT433lQiUZXVChsDYFAzpbhcM+GZF6H3h/UTmyD3PDmXUg
 HZy4rLZzuyscur7ocRS8E+ShOxj8GNdBUhGNr82m1nrhIPvYOpquWyBQLCd51qTZVR
 VycGQ8gq0Y+uLFfnS3QejHw3avfxnOZpxgTHwdwves1Pjxzcw3Ds6+et//geugnJQX
 5fvZCJtlLoAlUI2rWvIcsnxEWCZ59pupVuTC4N8hziESe6kA2xWju6v1zDDHzx7+yK
 l3MmX90EBgWDBVfpsos/uTjacb0ogqoYZcjj2whhUGm3eKKQ6seOEv6Y+mrsG0SLDc
 SFbZVZdGtkdeg==
From: Yixun Lan <dlan@kernel.org>
Date: Wed, 23 Dec 2026 15:53:40 +0800
Subject: [PATCH v2 2/2] mmc: spacemit: Advertise CMD23 capability
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-05-spacemit-sdhci-misc-fix-v2-2-613bedf1a101@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1297; i=dlan@kernel.org;
 h=from:subject:message-id; bh=+yV4Fe2MB6UOQR0B8Y6fYdff5Ydtonm1SefhnW/uypo=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrK34UqckLNnUhwMdtheTseu6fcnAdcF6InTm2a
 xU1sMsPfhWJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCayt+FBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2AGg//ZgQAO954jL/r1OjQc0ClG14XXn/VAiwsO6dM1pqe/dBYblAvYUkbb
 6GzQgyWbYSqTo1Fver0NcZY0rVWkDgcrOdw/VQKrp2pbpmrNgJ2cUykvbB4oQf++t8ggaf1+a3F
 xbczrssQmOkyzOZgXb+1UlTecQt6RdCrizw/LYk9z+G2oVtYQypQv7ywYVD9HJJrqC5JxeVBizI
 kwE4/F+0JYmMwb5q9EWyJqmUY6NylIU5C8ZwXsC/+PT2WiDsLWq65NdMPTu4bZk0t84cd6CUL/A
 93UivAVjPEo6y5GyZwUIe9NworV13NMACsOZBfS1HSw+xuPDzmnywUJyKsboMoNKpMIIEIcOo10
 sLXaZmXsQcA/HKa2ME3gBCUkGWOYFP4mK/ztBzMU9922E7sXS7ueC2IrH3cjKSLFX4Zs1A1SKgA
 fPIiKjW6nFXVe0mHLoIJvdSn7bM7Mhn5H8yfAg5a9iEvVcs6U3FtOPXj2+NCBdu8vZFbIWn5NeV
 +9Tn6DSuFhJ3+r5e61sKAihSMbivN27LWEg/bU11xS+qvjMqF4eimc5jSsRiXeOmpdJS69kwUbl
 /P1dmQ5wV4VEJ/fcXRzf2XohL4Mjs1hbybh3ox1RygZqZ5GOt6OyQsJFQjpRxvj2j0GyfU849sf
 mPcyZCVQmczqhiWRNj288jymIsaOuE=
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Advertise MMC CMD23(SET_BLOCK_COUNT) capability, so a multi-block
transfer can be performed using this command instead of a separate
CMD12. CMD23 will tell the card how many blocks to transfer before
the data phase starts, so the card stops automatically after the
set block count. While CMD12 is used to terminate an ongoing data
transfer at open-ended multi-block read or write operation.

MMC core will clear this capability for device which don't support
this command, and fallback to use the CMD12 path.

Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/spacemit_sdhci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
index 089f7c1919d..7bc1d31f4b2 100644
--- a/drivers/mmc/spacemit_sdhci.c
+++ b/drivers/mmc/spacemit_sdhci.c
@@ -600,7 +600,7 @@ static int spacemit_sdhci_probe(struct udevice *dev)
 	/* Set quirks */
 	host->quirks = SDHCI_QUIRK_WAIT_SEND_CMD |
 		       SDHCI_QUIRK_32BIT_DMA_ADDR;
-	host->host_caps = MMC_MODE_HS | MMC_MODE_HS_52MHz;
+	host->host_caps = MMC_MODE_HS | MMC_MODE_HS_52MHz | MMC_CAP_CMD23;
 	host->max_clk = plat->cfg.f_max;
 
 	plat->cfg.f_min = SDHC_MIN_CLOCK;

-- 
2.56.1

