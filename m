Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920F2606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Foq7sftT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+XT3pGD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1DE59411DC;
	Thu, 17 Dec 2026 13:34:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kPrrznubbbVI; Thu, 17 Dec 2026 13:34:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 07B50411E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514431;
	b=Z/yDQ4e5OnGiCMPYo4aYMMG17qUKMA/WzdGb0TDXIniQ9mkAFpk6f3wyC/g3HB3Eoq2Z
	 hNyPWuZyYy1UtasMr9Wus/VKmA5dnkEIMrsQBCm359RJg64H71ypSO7Gcyk1+D6g25X/4
	 5XxHHBh9HPV/ECek35Ige/1HZC4/rVbFUJSqF6Bt319rZUmwFbEjyMV8G200wI2eOetmH
	 ivogG3CeI4NMyAAXOhZbANreCra4ptwHuTLPfDWd/3giJRAW4BGPnfxIKzD0GdFyhCa1N
	 aE6Joacuzk4u1k9hL+9uhIw2TSugc8Xs08KX08tybHMIF56Wih542t1R8kWSWstObaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514431;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=J6vDn1PXtaLjygKLlRirveC5Wv9fJMDIfY91hHSOnfw=;
	b=l0Jv3MhKpICIyu93CGyvac/sTlgAM/VeFPtO78MGJY+lL3h5NnZ2/RCj4NukD8n97O8q
	 cXLikhwTfxdOgs6RgdkaIwkh/5uLd7IezZrwhkC2KX/ABy2C+1fYOn7AmALJRYuXqB0gS
	 PA0Lw2FEJf35ZhhinOUEIN3y4vmxTRbR0hqvVFBScFRDdkffi4UIk/kxvd4WXVoLYb/Ma
	 RvqGbHAiwB5wWOEOUOCjdG68zLAoIAPbZimj4fVLMFkZSZexPURW3C3ioEKTzRga3pfL4
	 xbkP7IbXKacRbLx71x5L0A9GKU+F4gCcWSKHQP3U/L4JBIjj7nSDwCqubimtM1frNSg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514431;
	bh=J6vDn1PXtaLjygKLlRirveC5Wv9fJMDIfY91hHSOnfw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Foq7sftT4J1I55WOdMrSAxV3NxIDGy5iWdEgViVRjKLGqw45+QPtQkSlzhv57G+6B
	 J0b63TZRTRtNVaH9/WMYR3Q8UFsb5Sn9vqLplAFCqoE5gPvpFyBJUGmPYheem0DdzX
	 vJLwt7io0T1dNm3CXVPZhPgwY8KVlsQOqY7AdUNN/Kz3zpk6NBp3NcLVC1AT7fqeGj
	 yCdBmeKWdIASZIhz38gUovCkJQUHpQ7Q/SoqlPnZzHFzusgux0HiRG9FVtz0VJwEag
	 4BeDZvxAEijdZd7GUnUWiT3b1bHHTInsZxvg6PO8FOwvT4laFv3LYPJs6OFGwsmH/+
	 VnjnZX0CGPvCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 07B50411E2;
	Thu, 17 Dec 2026 13:33:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 268FDE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:19:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0CF3F82176
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:19:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tDz8BiwDEbax for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:19:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 62D7482179
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+ghoker51.protonmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=k+XT3pGD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 62D7482179
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:19:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B622344914;
 Thu, 17 Dec 2026 12:19:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F00DD1F01567;
 Thu, 17 Dec 2026 12:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797509992;
 bh=J6vDn1PXtaLjygKLlRirveC5Wv9fJMDIfY91hHSOnfw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=k+XT3pGDaD24TySKHkvTkZL6R7FQ4T8oIYrfKzvEau21SdNnX9mM5GJvwYcKb5q9b
 rQErYFWl/7PDVx0CyrVarMMV7thNNp5QZWQJD9QI5BnTPXTujU0y1SeVNFNYb6bzum
 t4TZqb8LLlhP2aIiiCvxG2mfGL3VTTliixLvvu1EawARBxHDP6diyktXsd9uVw8nox
 hlljMEKWLAc03yJkjkC48Oq+HQdrT1HSl03vG2An/lUvO1czy6xnf3yRBKTZslNf4N
 iBZuP5nwSDWZrtsdA45eSnsBUjO/r724QGj54HIH7P4U461O5SIs8np5MBodcPqJ2i
 fTRoUgROU+rBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7CF0D54C30;
 Thu, 17 Dec 2026 12:19:51 +0000 (UTC)
From: Simon Meng via B4 Relay <devnull+ghoker51.protonmail.com@kernel.org>
Date: Thu, 17 Dec 2026 20:19:40 +0800
Subject: [PATCH 1/2] mtd: rawnand: meson: report busy when status polling
 times out
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-meson-nand-reset-v1-1-7b14549199e5@protonmail.com>
References: <20261217-b4-meson-nand-reset-v1-0-7b14549199e5@protonmail.com>
In-Reply-To: <20261217-b4-meson-nand-reset-v1-0-7b14549199e5@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Arseniy Krasnov <avkrasnov@salutedevices.com>, u-boot-amlogic@groups.io, 
 Simon Meng <ghoker51@protonmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1227;
 i=ghoker51@protonmail.com; s=lx06-pgp; h=from:subject:message-id;
 bh=pFj3mrw0ZCQREtSEN4lo5cgfM/VfSVnU/oUj3C6H4gg=;
 b=owEBiQJ2/ZANAwAIAbb8b0UVDum0AcsmYgBrI9Nf15WMjAlNpiC3Y3grqoy1p3enBGtmhtTyw
 w0veDzur2aJAk8EAAEIADkWIQQqIafb7oLS167ZbQ62/G9FFQ7ptAUCayPTXxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQtvxvRRUO6bTNMQ//aTnF/pN9gQIOSF6h+9TyF/5QzPSPrvw
 xHjmreGNRql/6h4WZHOGB4G/EPzFO62pY0rndkOuj4UMesXJ/Mancrw+k/f3dx0c66IiPXz2alm
 wgPpNfkx2KtjOl8rTwW5fkWYNRxMu1omO9FBKpHK0NTVqof3Hs0O8Bc2Mj2ch66fqtFkefBOmwh
 MVHMPscBXktn0zp8KOT5UssdJJXYCvcPaLm9gwJEr1ZHhacvSa23VRHacKwAgZ/QwcEgOx1N8D/
 aqHC5wzTu60fWI6IdppT3TtIRtDeeavUtR7VafVh+HAF72dM94LBAx1cMgkwZvuVVXuJ/5pQlbo
 JGsyh+VX/c90PwJ8il1VXNfveIblmeq6aAAFM3Cju55MSKQmC2sNqZQ8/8jHIEmied7yUMRldpN
 UFEaE+7E5YZrI8dpN8WzR0PEB4mAGmvrhX2vMqWTMxwa/jyJrB9whI23uZ/enTmJADkzI4UVD1H
 XY28cp8TFXiGU17zzfU1aQWYvl9byb2z7UVQc43V2l6Xq9WRfRC9zLBy1puBaDDtp8Opw0PMtJo
 YpaBVPKqaARSsT3fIRHF1yi7SwDRION5BbmPiQgdetVrkq3JddrYfJiigy2sFeOtlOhCbPgl1Sm
 UvkxOtUyJN7BB7NHev7fJbu0YLNf1jRHZ1GwsqbxzAcYjPgnqyXQ=
X-Developer-Key: i=ghoker51@protonmail.com; a=openpgp;
 fpr=2A21A7DBEE82D2D7AED96D0EB6FC6F45150EE9B4
X-Endpoint-Received: by B4 Relay for ghoker51@protonmail.com/lx06-pgp with
 auth_id=1910
X-Original-From: Simon Meng <ghoker51@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: ghoker51@protonmail.com
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Meng <ghoker51@protonmail.com>

The post-increment in meson_nfc_dev_ready() leaves time_out_cnt one
past NFC_DEV_READY_TICK_MAX when the loop expires. The comparison
against the limit therefore reports a busy chip as ready. Conversely,
if the chip becomes ready on the last read, the comparison reports it
as busy.

Return success as soon as NAND_STATUS_READY is set and return zero
when the loop expires so that nand_wait_ready() can retry.

Fixes: c2e8c4d09a7a ("mtd: rawnand: Meson NAND controller support")
Signed-off-by: Simon Meng <ghoker51@protonmail.com>
---
 drivers/mtd/nand/raw/meson_nand.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/meson_nand.c b/drivers/mtd/nand/raw/meson_nand.c
index 7e683f49..3017b994 100644
--- a/drivers/mtd/nand/raw/meson_nand.c
+++ b/drivers/mtd/nand/raw/meson_nand.c
@@ -922,10 +922,10 @@ static int meson_nfc_dev_ready(struct mtd_info *mtd)
 
 		status = (int)chip->read_byte(mtd);
 		if (status & NAND_STATUS_READY)
-			break;
+			return 1;
 	} while (time_out_cnt++ < NFC_DEV_READY_TICK_MAX);
 
-	return time_out_cnt != NFC_DEV_READY_TICK_MAX;
+	return 0;
 }
 
 static int meson_chip_buffer_init(struct nand_chip *nand)

-- 
2.56.1


