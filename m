Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FD5606A683
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l7glqT28;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpXfi2Ag
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5280B40697;
	Fri,  1 Jan 2027 01:46:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pA7loNEIazzq; Fri,  1 Jan 2027 01:46:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7E1904067A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767985;
	b=DZ3bqp6elccuT8amw6ABmlRiIEZ2M69akMKdcrXGm3E1taQxRlADbBP8QJ8c22J+62ne
	 gqspFfoFNfUUHcwq2KcW1c3POVECKlEi10QKsy3HWW2e/tpARcQluaAt4b8aV+tnXVGhl
	 Qm98Kdtt6wyCqpDORRmfCZGDoOaMQwxk40ymnXw1XW/VJD/LYa2YxwsA56ZjJTyO/BAoI
	 nNABqBKmiY7lRMYgiRpGTapm0wVPWTiTKJfe77PseSem6WRJLILz3wMbNm/kEwWJ+KN8Y
	 hBDxX1shtRvKHUighbzfQ8ynnZwN9QeED1vAL+M2/oBs68TmHXVjxJf/PFpVz9PF23Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767985;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=I4h86Eq/LK7Eo9Jd+hMSjCd/agVE+sZoqmxJrkefVZM=;
	b=bDFXtLx/4l1dcffPpo9AS30sFAr0TeUD9tCVKWo19OHOzaprMZplHjWvVKlc601fBTIz
	 KpROQyAFXwNi/fhSRo7fxvCiOhKxyIoLHF1dAbE2F+TEdh/NJX7RbvP5zVUqCnl85ZuGv
	 VoiVez3BBb5XIfpYsDPQFsUNoGxGqYZPLb11gPJLJwM5JIuCfJsIuNIb593MSUbR+0XDQ
	 t4wiWqF266WV8GzAciD/8x5HwOa/77FmqaL3CMlRNXL4Mi4dPXpOIa2HVXTeEzbng95h5
	 ALI9A2/a5xviy4y6zSmhIfjPG8YOX3R0r0akdy3/cKFf8GonXwLN9bLnMUQe+0Yf8kg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767985;
	bh=I4h86Eq/LK7Eo9Jd+hMSjCd/agVE+sZoqmxJrkefVZM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=l7glqT28uor9JyJLaU/tljHHULoDCSrm+CjBoOrNgmLv0O2RspJSXVCxPIagjl98F
	 wxWssTBtbXAwwwFovau/IETR6zrsIbdRn8Mw+wtMNuMCcupM31X13jnkxx1+SpjkOx
	 epxviD5wv8yyOfIo9N5y5rPx8QbbSYXbc25+rosp2p6SYkGzIcu1pHg8uXUq6NrxbW
	 sd1S/8B4kM/shFXwSbgntqDe+0VyZnxDQnu8n36Mt4e/KevVCAYj7hZe39kjZxSclx
	 SIHf2CdGw14pU4PHNHXL26v7w9fzN43Np3MlFMwb6qrrH8zqKsfeVVEwVc74SW87ub
	 frTVhyVGNgddQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E1904067A;
	Fri,  1 Jan 2027 01:46:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BFDAE95
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6E265402B4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bl0lUCASt4e6 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B041D402A9
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=KpXfi2Ag
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B041D402A9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 60D826114C;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9AFEC1F000D0;
 Thu, 31 Dec 2026 19:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744994;
 bh=I4h86Eq/LK7Eo9Jd+hMSjCd/agVE+sZoqmxJrkefVZM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=KpXfi2Ag3AVPhNdW0wXbT2acIQUObcH2nPG5f6daHiuz1+jZqgIhhJEMDotEozqfb
 1bpGX0878wl6xJiDulSrSi3bMgs2waUY6kNL35HoSXljBc7GQxR5d6dRzljdsttmQj
 6cdJAt1ukQIIdbjGPpr0vUFggyrfGQhTFP/lceEedt9mtK1TrlKWFYAz5Ff4pgTJvb
 YUE6nAxbo7/N9cDLXV2N6t3AzKdwsz8eN7J89DII3+iV0f1KzHz6P6jB1lf3M6cG3A
 fkZA4+I1GboXJSss5taZdQ/ysKyhJ+3nUguqXfhg9h69+WBoT6eQWMJilNeVd6Nkn0
 OYtjv5fhd9hJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2F08354E9C;
 Thu, 31 Dec 2026 19:23:13 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:12 +0100
Subject: [PATCH v3 07/14] configs: pinephone-pro-rk3399: drop the eDP
 display driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-7-6695bcd44f80@protonmail.com>
References: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
In-Reply-To: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 David Heidelberg <david@ixit.cz>, Rudraksha Gupta <guptarud@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=815;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=/DL9aB7TFmy8w2Pr63mYTfJ43z8u9p2ewvpNNACZLv8=;
 b=6dv9excs1uNmKOxv8YCY05ik9hZFdRMw8ue+pXJqahmVkm9Y91IhGvmgenkiamvpmVvzoTYHd
 swfNrcW+sYQDtQGNsT5fIyJ7wctLGYbjMk79fnaLwlfxtIiOcx5Vw1R
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

The devicetree of the Pinephone Pro does not enable the eDP controller,
as the panel is on MIPI DSI. The driver was likely carried over from the
Pinebook Pro defconfig, which does use it.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 configs/pinephone-pro-rk3399_defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/configs/pinephone-pro-rk3399_defconfig b/configs/pinephone-pro-rk3399_defconfig
index edfaad80fc7..f2ff7f64497 100644
--- a/configs/pinephone-pro-rk3399_defconfig
+++ b/configs/pinephone-pro-rk3399_defconfig
@@ -83,7 +83,6 @@ CONFIG_USB_ETHER_RTL8152=y
 CONFIG_VIDEO=y
 CONFIG_DISPLAY=y
 CONFIG_VIDEO_ROCKCHIP=y
-CONFIG_DISPLAY_ROCKCHIP_EDP=y
 CONFIG_DISPLAY_ROCKCHIP_DW_MIPI=y
 CONFIG_VIDEO_LCD_HIMAX_HX8394=y
 CONFIG_MIPI_DPHY_HELPERS=y

-- 
2.56.1


