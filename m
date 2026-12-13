Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2D6606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 06:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tvgh+3Bc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSZFQolR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 86289606A3;
	Sun, 13 Dec 2026 06:51:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hykq1eT2KVQA; Sun, 13 Dec 2026 06:51:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D1FF86064B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797144714;
	b=oRB9AAQHM57z18NLd9A0bkozy9mKRl+4S+B//8gxs3BVCE1NNxbYP4xpor8cVJwqC3/s
	 SY3HvqKN4drwQuOcg3pc3YF88dvrl9EHr3wWbxkH++NeNk/7Dj2mXdhdewZfERN/KCWuc
	 sEtJG1tvwUKtEvUP/bbGOB2edfyELUYfZFYmQNxil2fM//8bOai6QAsZtgsWHLvpm6fWd
	 Paf3uNsyA43Txlb1SJ4fy4RL8q+ObReRsnVyMHFgddwp7gKi73FtDYPh7Bn3RAyd1kCjK
	 Rt4q+wY+PYi7lDN7XK0FmS05IWTUe74pknqJ+Z6zozXNm+sHnIO7PgRzH8as0Q3/LWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797144714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VXlNK9dtDcBpfJXCgksrdUyyIq8nsgckxxtmeF0GQmY=;
	b=MK7z0+2Yis5GfWGNFQFHg0lnj2/rsZk8Z3orBAyPN9BrzfXNH2mZGhRBBELrWj7D3Hla
	 ar9PzjZCUQ1uobjo4PW0VZgeiNAmYD8DFOsPBRuMgNkau3hIRCeLHAVKh6CQSQzRxP3HJ
	 smwklHY/G49YHvYDG7/xb8AK7SYwzRt8RWwp+9AKzCO7mjPXrPD8ILXKbX2wjFEktPyhG
	 Bu+Zc1ynBUDj0R9i6Gfy7cg3P6SXTeQt2e/cpZrn2ux3AkhSCzWAtG0KRa3t/muLS1PTm
	 dHoQaSuoF7Hve5jxZk8oKpI0QhpeT/RbS1DOuJ0Uwg6avEWNaTllWyli19iE6Df3rkw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSZFQolR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797144714;
	bh=VXlNK9dtDcBpfJXCgksrdUyyIq8nsgckxxtmeF0GQmY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tvgh+3BcTWPOs2sndBLCMP6sDMUVvQBXipuWSreF2I1gqoxQK0IJ8T16UAeYA/GE6
	 THe0cLjW1kh+yLylsq5qlYBBols70HkKVan27EwzxQYzocUrnOk0nc+uVzDxlO+9Bd
	 LNWrFq39Q+2Dj4BjvGAwk57UU+r5imnqS2M3376m4cdB/ttOTiTtoH82Ym2r0AJchu
	 bFItoQdX3F3YJcmkN3ztMQQXc8PuOtXyNmnvfkSpbyx4EF3NjXLgnH8KBZmoMEAS1B
	 3U3KLNj8ZuLh6VkVtM2wi1TQt3L7czgHVPlrCngU9SoD7QoVYQmwmSLlDETJYTD3VB
	 WHm6tqYgBgyxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1FF86064B;
	Sun, 13 Dec 2026 06:51:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BE739762
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 06:51:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B0A386064B
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 06:51:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1XtmX7Fj95sN for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 06:51:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EFD5460649
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FSZFQolR
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EFD5460649
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 06:51:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B757600FC;
 Sun, 13 Dec 2026 06:51:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3D2D1F01562;
 Sun, 13 Dec 2026 06:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797144710;
 bh=VXlNK9dtDcBpfJXCgksrdUyyIq8nsgckxxtmeF0GQmY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=FSZFQolR2tbhTw+DL7mFwH5hKwtBD7HOdoinnb03tVfDKD0/Ec4FHLBdT7oBbXeW8
 LViCHOPFjnoCTEfZ3oqBv1r6hS8I/wLxW6EJ5nvs5BxAsqB+uyAEV+uvSXXa4dGr76
 VSdY0lEU/FrnDpK+4WKelRJUg8ashfF2w3pqPpW8ga6UZ34eWn7bCnaz7cOashHDAd
 TDwwAnfY2WmHGomysto5i1AYrnVP7iXv265iwmC3NvfEEqiP9xuISF25v1QdVP+X5t
 mKFDMfaPzuYt46ZvvGcGdkhMzJ3xFNMIHR+Au/FS08ewit0ognPS8nCr75Dgfpzs48
 83ztzWIWyWZ2Q==
From: Yixun Lan <dlan@kernel.org>
Date: Sun, 13 Dec 2026 06:51:26 +0000
Subject: [PATCH 2/2] mmc: spacemit: Advertise CMD23 capability
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-05-spacemit-sdhci-misc-fix-v1-2-2b5a5cf58389@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1307; i=dlan@kernel.org;
 h=from:subject:message-id; bh=PzqhY8DvfxY3TkbwZ22dYqY3wR+pCC2OxaIS7PyttP8=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrHkB2Y5RXSmpaNFnKKeEsixDHRIpzPTNAbrCcR
 d0AMECxBSyJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCax5AdhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0QeA/9EUypDo0KHFd1Yt2FctE4MKrBvWs3f2mHP4QWkgRJXglBckfJhkW3u
 QLrZcuaCY+5BSkhRxz0p5lOHviQtc/HrQQkKsEj+kLfglzFHyzflycXARiWXTcTOSIICBkJZpBX
 GoEsMtYNM8fjW2omE1tgxvzAPLVk4rs5poEWl5P553jS6jYikB1C7QBCmZB1IZjSYJHEDE8Y5rn
 e/nPC3CTHZLKzIqfGUEfBp6Z67+t5sXHXyrMaLICByq6DyLeafDj7Rus5Z3XtYEKj29gcUQpLKR
 ngGkFFf9eWyQ/YZ8/f1BnmN5fI9KwaOq8O/zoIG8U9F/qyEwZAAsc4E+pHNcmgAcC81WqIMStDC
 VMg6AOguqcWjGxljwsG6lYqrkp4KM4IycctJ9ch5eBnAozx8ZvhKXaEUG2z4aniV47eWviCioT3
 wtnsI/U37mA+O3Xuvdf43K3/k7rikLLVQsTcyEnxiwsgt+JSBAuETouAVfUCZKUifCFF3pYA1VR
 6k0VZpejhxuYKHZWzyEgmiDMcjgUFBE9ckurLTgBp2j4eTflj8jidC+5P4pujIZ6nPtDpj8FzCS
 d7xBrJe0dnjWgxxqU1EOeGda6UV0G5FdkEuWv9i7fEbhB9+b6uOYZUT9Pk7Q5p+LNqVw4FmkpbN
 f6KcEkFVgtCinXVtVhlcQ2zfNKEArk=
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

Advertise MMC CMD23(SET_BLOCK_COUNT) capability, so a multi-block
transfer can be performed using this command instead of a separate
CMD12. CMD23 will tell the card how many blocks to transfer before
the data phase starts, so the card stops automatically once the
transfer complete. Compare with using CMD12, The downside it does
not always guarantee the completion of data transfer, as the
underlying device might be interrupted while data is being processed.

MMC core will clear this capability for device which don't support
this command, and fallback to use the CMD12 path.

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
2.56.0

