Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A2B606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jt9vpw3a;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuxD+HSc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D4E358216E;
	Thu, 17 Dec 2026 15:26:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OdlgqBxSjjJg; Thu, 17 Dec 2026 15:26:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1CDCA8212D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797521171;
	b=GbYhcYw3B6yJPErxxAwPYJ3B2qB7CJmKN70CJWA5LwBrKzAnAyOsvhKOkpcYghb293wH
	 o3huXq97483q4dhrEZ+nk5nAL8fXqDI+RCIt2qUL9KWaPPtNGSI3sXYRFRxorlqgWC6fk
	 mJmVg+qnaivFoVlKKCiIMZjSDA0jdwejOyLTHLGyrymHMduEVGCVVA+w7O4ii9FfKV7q8
	 mE16w3TzTO//oFsp2gQaHXkN5a9Kiyj7B0mvAM/qrKn7nIYNHExaDVz2SUaRR3BFrfoFJ
	 n7YXKzbt1+d2h2lLzuS58wt1JyPtp2GE/BJzqORHyhBpMJwOp+cE2Pv7Zm5hsXjwc1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797521171;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:X-Change-ID:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KGhYix/oORJjIfHcNxO8xTj7eqAJ5WxuiL4KI/fVbdA=;
	b=Z0jydPlS7yfZjYfwDF0j/JLawt/5Z2WFzLxaYQhSaJesFBfHYuiVXRD1KWmMAJEvI5tF
	 ITDEypNy4BWPlWWQaGWgAmKbYgKCsbyOhRtMtNTfHIQPINlRGyqIJupqB3irSjfLaxWS5
	 3ycepjMgsQc5SKExuAb0s0SOa7vjyCEfA90Huq6D7huz8ItIIv9K9TXlhWUZwpfhDquF7
	 ElMLIoma9m/kUHnm9rWO/HJGA+iHKA+NI6bh/a4U3BmZO/ZNeMH+wYsVB9aBru0ITQlir
	 zJMQQoDRd03c6Fs/5Cr3Znowo6ny7ceVhtSh+QAEdXZPYSQWleV9UPW4lwXN2nj9AJw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797521171;
	bh=KGhYix/oORJjIfHcNxO8xTj7eqAJ5WxuiL4KI/fVbdA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jt9vpw3aDjFm6Vdyz99TKy9zhh5Q7u3RYVAqglGvEBcDP1zq8231KW57Sa3o4vpv8
	 oZixFYpG9iaPk8UEDKZruyxhDQQkR5dIS01kXzKn1YNRHysfN8v2UU5SDz5j/zeslu
	 wVMTGXrW/7F5VzDqUGbhT7jt8ZiDmqAVcVHvdLxGhICOhDdf8LR9sJfpUPHXkGh2lp
	 HLveHG4kMDjtGrnGy/a2htIjgEZAzOwegxOsvsxys5a3cUjQkJNegrkmsxzi72rYX/
	 y3szf1bjGkAIpQ0osrpV3KxubX2r44Zeazf8oOzYXW/dJqcEIimis1FTXJW/jH4NKx
	 ahOW4HNUlJdcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1CDCA8212D;
	Thu, 17 Dec 2026 15:26:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 630171BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 480F960F36
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xVuP2ywPGEjI for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:26:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8677560AEE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=NuxD+HSc
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com
 [IPv6:2607:f8b0:4864:20::132f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8677560AEE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:00 +0000 (UTC)
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38a4e434818so1153170eec.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797521159; x=1798125959;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KGhYix/oORJjIfHcNxO8xTj7eqAJ5WxuiL4KI/fVbdA=;
 b=NuxD+HSc+Taqegq5HBgk+7rhr4e5CC2uQOodPWIQGI/LHF4znE9PSJMW1crM4bvBg5
 e/pr88ElpIVY4PXNrmJJIqrb05DQtrnYHRpZlN0ckUCfhuijp4gJanIlONqSPLYVYAGG
 +hXS0SpO4t9Gt4YjP67JDz/OXa8kPdgnrg9KrRFZfNiVzBhPZwkW0j7sKpu5e6ey+jLn
 rw4i8WZmOgOO5qZk8FoZMckjTPnTcIu9kH6gMSr7+hdRlkQf/zEMVqNAk2czR45JKtc7
 19CYjQvt+2/gd1VnXq8aJ3VBqpd9LhbOBRvamBEqr1ub/ZmG4PdjHyAxYOGKXcVeNNBg
 OGnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797521159; x=1798125959;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KGhYix/oORJjIfHcNxO8xTj7eqAJ5WxuiL4KI/fVbdA=;
 b=YhUXsfsb+/yZzOAPOHueqEAfTScmM9Ps1wpjXFQIlTR5ZmUyAswVrPOmPPtI1O2/Hi
 YkknSQmfZQCHIr2/hbXde2d6etspoLI9oPLUvws6svd59AlmX3Nn23hD6nHKDOjwravK
 ZyAJ8LHsNmRs5ciE9FtwCWOiuPcK86adePEmQNkd0v12Y47tzw/scDrQAMuOSGyOFPJa
 eYUmSPi33mkHcnNFmgyhGk2+1vnRead9W3k5Wy/NRtTMaOegZT/OEihcrtdxTBm6QMGG
 ba33ktHVQrtrrrgWKsYnSPWbRtFrfMzFIKyPA4aZXkg8fgL8Ak43D7UNr2wk8DP9NwqE
 n8nQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGc0CsUQWjbNCvChOL09DsEoy4DhBd6C2UDWRrHSefWqzV1YkJLnsJ1P3D2trFtyhJzXR6B59c=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE427aJyQK9Uv3Z55CbLzWwbhi5uuUQELzM+NHkfktUI6ZxvHky
 4/JfJqAvkp3HFiXKAEdhcP7rJCZ/K2O7x/YUBJ9dQSsH+5t3mnmiYiKQ
X-Gm-Gg: AZFdTZfQz/76Yb4ntPJno0I9Rzrx8N/dP67xtEbjOBqlGvZ9jGTJxiWwLEgcf5TXQoh
 VTHhVGdOyaXPVFHhM0b1HGXaRNgCfoSCGMRPe/aLluJAuLRG0xyqjDa7Hp6DKmt6WJ+LDZLrquj
 lB7Bn8KYh5iYE3YrHWfQZMedeQdD9lFetm6SGzicqUpfp8eeQPdnRZCKdA5z2hG7tkXVaghTcYk
 XMIkx6AMNMKnKPen5IV1eU/zn6MKQ2nVqW3uBg+NAd4jochtfpsGyzrr1uvEssC2AdLb6Szy+du
 duWPf3bWEmSLNW29AifK92YgVIIYrLWEyv2OoTNP+TLIteEWVxIgv3N6ava3SiDiVzI4fFBscB7
 GGi0VYG5m4IyA6d7jpLoG5xY9DnIiBB9AvC8SPJspKo1Vxu+PCeqYpw/ACiga9HvqGfLtrq1RfE
 SUIkIrFdRC/MAT6J38B38lOhNidyNBKyQevHdC2f+uRB50C97/rbXeeX6hl2f5cuTvPqG4lnamD
 qa912NwRoxuiegYFudDTwv2ThWth6yqFst5jstm0k3naF3gm3O2mCqQbJ7HFSalN421XBpacTwU
 e4EQIg5qGVU1iVBVyrGdvmIcYw/Hm89UK+wP/WeyJrrJnsUOysdvTA==
X-Received: by 2002:a05:7300:7496:b0:386:1901:d994 with SMTP id
 5a478bee46e88-38a725a95bcmr2866456eec.5.1797521159037; 
 Thu, 17 Dec 2026 07:25:59 -0800 (PST)
Received: from morise.home ([20.89.104.82]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a619ea61esm13436247eec.2.2026.12.17.07.25.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:25:58 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Aswath Govindraju <a-govindraju@ti.com>, u-boot@lists.u-boot-project.org
Cc: Zixian Zeng <sycamoremoon376@gmail.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, Eric Chung <eric.chung@riscstar.com>
Subject: [PATCH] mmc: core: disable UHS for forced non-UHS speed modes
Date: Thu, 17 Dec 2026 23:25:49 +0800
Message-ID: <20261217-mmc-uhs-user-speed-v1-1-7733999ddc9f@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-mmc-uhs-user-speed-ffa253466a7a
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797521100; l=2153;
 i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id;
 bh=0h0sycWB46c7v2/0E6mz1BWaEyBoJAzmiEuX+B0ZBcQ=;
 b=wqeFScsgKo8/dB+MfYoTUN/EAn0y9dxAR7T/3Qi/CYr/7iNNC5lMRu6EBRknK3YYkEi7da9rL
 mDN+JzJhJEeC3dczDcd/tZv4cN6TFakS6NWmOdS37g19I66Vqiqcqln
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519;
 pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:26:09 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CONFIG_MMC_SPEED_MODE_SET is enabled, mmc_start_init() filters
mmc->host_caps to the user-selected speed mode. However,
mmc_get_op_cond() still checks mmc->cfg->host_caps when deciding whether
to enable UHS, so it may issue CMD11 and switch the card and host to 1.8V
even when the user selected a non-UHS mode.

Disable UHS negotiation when user_speed_mode is set to a non-UHS mode.
Keep the cfg->host_caps check when no user mode is selected so boards
calling mmc_get_op_cond() directly before mmc_start_init() retain their
existing behavior.

Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
This patch fixes UHS initialization when a non-UHS speed mode is forced
through CONFIG_MMC_SPEED_MODE_SET.

When a non-UHS mode is selected, mmc_start_init() filters
mmc->host_caps accordingly, but mmc_get_op_cond() still uses
mmc->cfg->host_caps to decide whether to request 1.8V signaling. As a
result, CMD11 can be issued and the card switched to 1.8V even though
the requested mode expects 3.3V signaling.

This issue was observed while debugging UHS mode selection on a Banana
Pi F3 (K1) board: forcing SD HS still triggered 1.8V signaling, which
made the mode selection fail. The fix disables UHS negotiation only when
user_speed_mode explicitly selects a non-UHS mode, preserving the
existing behavior for boards that call mmc_get_op_cond() directly
without mmc_start_init().
---
 drivers/mmc/mmc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
index f9110c365fb..dfb8dc3d093 100644
--- a/drivers/mmc/mmc.c
+++ b/drivers/mmc/mmc.c
@@ -2976,6 +2976,11 @@ int mmc_get_op_cond(struct mmc *mmc, bool quiet)
 	if (mmc->has_init)
 		return 0;
 
+	if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET) &&
+	    mmc->user_speed_mode != MMC_MODES_END &&
+	    !supports_uhs(MMC_CAP(mmc->user_speed_mode)))
+		uhs_en = false;
+
 	err = mmc_power_init(mmc);
 	if (err)
 		return err;

---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261217-mmc-uhs-user-speed-ffa253466a7a

Best regards,
--  
Zixian Zeng <sycamoremoon376@gmail.com>

