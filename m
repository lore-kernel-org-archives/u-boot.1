Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7732B606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SBezBEnL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LksOfddg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 548FE8234F;
	Sat, 19 Dec 2026 14:11:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HaV0NyADrE28; Sat, 19 Dec 2026 14:11:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5934682342
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689475;
	b=SxpJHUxfC/CWK25CYOmYuc+HnrY4ffZvf3rYCYbKTRvcaZJ6ncI3WI7A/rnEOQTzpNRL
	 x7zY3iqJd6AY31m1pbG254yIfHXQEP4TPHjWw6+JF/vHmJVN7wLb6TzarSakNcy9FBeGJ
	 gkt7DLSqxLqJAn6xgYjfjksgaNqAKDrosls0HI6lnifU+YQkkapb0pMUuvTc5qXqMlmm6
	 srDE1tx9H1j7wVz1aK+WUOKiZHBFMEv2Pr0NQPqduNm4yyWqglo3IqYV8uv3GgvuKHcZU
	 jBmMyVqV5k+jrZOQrjhTpAldkljkp3QCvMkPVO9u7nVrxwAt5ppQ0nE+gtltQ3AlTUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689475;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=wBcCBqDPURXfMXN8Wr8vRLZo03UfUKYt2hSzCL4GaSI=;
	b=al2QPZS2mjAM1JK9KYpfgRVMUqanyek1LZ4Cnr3GERANJqOEDuYaO2ZRAJoKK3KLZy8E
	 KPL/MXDV8Fg8q6sYRG0dun6ZxgOYzx9XrUp8MhalyV3hLG3lT8ZX97NvnwfvSk6baVNJ7
	 JA34G7p0SmoQudo/pYtf9KmaXemdIkxanVyXYzGC6TYoxm+RByw4cWyLzdtuSbWxmoi9x
	 o4PkNt6egbeD0s0yjizxYdX443aa9U3Ab93p7KNU4GZDHtYIdR73Zh7sfug9IyMDj8OZO
	 okhv/HBDg03ns2rBg7ViwDjcwsbtJDi0hGnFiACmp+UeOM2plL9DVAjkORyhhDcvg/Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689475;
	bh=wBcCBqDPURXfMXN8Wr8vRLZo03UfUKYt2hSzCL4GaSI=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=SBezBEnLAToxIX/bt1hylxAekg4vGTClmB1o2jbf+pEjdNaC7AUmKn308FZ8F101i
	 7IDt/BHlzN2uHofMa31Oz62N1j/eWRucadx/U9KlH2ic2dm+6kFPDkKo2pIB8QSgHW
	 iRsSFgoh+J9fBSRg0wlNNGlq7avhy62BCB94gV/LVlqaQZvo/IxD2xHRGy4QVEUEeB
	 lLxV20Yhzodcui2agD2DaKBMV6RzoGdffc5k5eGAKziu9sE2HhNrcg7LeBRLIylXWg
	 Il3hJqQujTEIbRq+TO07z3EznQO/Eh+ljAa40sGDQVHH2NRNjClj2xqUPvojE6Tw5N
	 mms11fwPzGXwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5934682342;
	Sat, 19 Dec 2026 14:11:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C4404D3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B64584009C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tF8Aph4OuJtB for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D818F40068
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=LksOfddg
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D818F40068
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0331C4186B;
 Sat, 19 Dec 2026 12:49:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 595FB1F000D9;
 Sat, 19 Dec 2026 12:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797684563;
 bh=wBcCBqDPURXfMXN8Wr8vRLZo03UfUKYt2hSzCL4GaSI=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=LksOfddg8/6VHC64CZ2hlDiNBRrSMHQnqob9LtXTJqchVVfWOgskhAnbDoGGN0Hql
 XA4msf/w+jWwCkGUVaHY0PTeQhjuAyblrs1zAMM5LC6hTLT/SA6WUhC5G4AJylU7KU
 WGqaoK/lyTCTPcOpytirGc/R78KxdARP30n6PES7hMkiiYM2K0rwdqlFm5Re65/2pS
 /UhszTNSZ7sDXz4Cz9GNlI+uWFGelrlrKx8mStjc5PPmqkQI+8taFjpwIuxdChKx8w
 /xSiTAn/DGDP4nHdVKJTEP5ViQPLnR80PTlbYqNiXVnVBakW9B1T8iwr6zlzzx2tSB
 xFSychCXwuQoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AC62A558A4;
 Sat, 19 Dec 2026 12:49:22 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Subject: [PATCH v2 0/4] video: make the alpha byte of 32-bit pixels
 configurable
Date: Sat, 19 Dec 2026 13:49:04 +0100
Message-Id: <20261219-b4-simplefb-a8r8g8b8-v2-0-6d209b8ae432@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0Jm7Zi2wdK48h6GRVsGGAOUtEg0h
 LsLGHcuX/L/ewskikwJrtkCkWZOHIYN1CkD39qhIeRqY1BCaSmkRpdj4n7sqHZoTTSNcQZV5Qv
 hSOe1d7Bdx0g1vw7tvfxyeroH+Wl37YuW0xTi++jOct/9EsX/xCxRoqeCjNBG2Yu/jTFMYegtd
 2cfeijXdf0ALsoyn88AAAA=
X-Change-ID: 20261016-b4-simplefb-a8r8g8b8-2dc70be64fcb
To: u-boot@lists.u-boot-project.org
Cc: Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Tom Rini <trini@konsulko.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Aelin Reidel <aelin@mainlining.org>, Luca Weiss <luca.weiss@fairphone.com>, 
 Simon Glass <sjg@chromium.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>, 
 Petr Pavlata <petr@acrux.cz>, Petr Hodina <petr.hodina@protonmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Casey Connolly <casey.connolly@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797684561; l=2086;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=ItkM5t/L88qHhcyZbm/TZYSBUJvGu0tt4/VSTPUnv8U=;
 b=p4eTRyX5ssqzDTbarhs7+uqmwv0zZ6XSEWoKAQk5BXo/+m+3W9rIIaDeRYUFM5o1ycXYMcIWZ
 RIxfYZO9UebC068KTuGmup9WgJyPzBiHwDLAggQg6btOntGfmrgR+Ro
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
X-Mailman-Approved-At: Sat, 19 Dec 2026 14:10:38 +0000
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A simple-framebuffer node with format "a8r8g8b8" such as the one on the
Xiaomi Redmi Note 8 Pro (begonia) stays black as U-Boot leaves the alpha
byte zero and the display hardware blends the layer as fully transparent.

Add CONFIG_VIDEO_ALPHA to set that byte. It defaults to 0 so affected
boards need to set it to 0xff.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
Changes in v2:
- Drop VIDEO_A8R8G8B8 and the simplefb.c change
- Add CONFIG_VIDEO_ALPHA, default 0, for console colours and bitmaps
- Fix TrueType text with a non-zero alpha byte
- Replace the comma-operator ternary in video_bmp.c
- Add tests for bitmaps and TrueType text on a 32bpp display
- Link to v1: https://patch.msgid.link/20261017-b4-simplefb-a8r8g8b8-v1-1-ce7e80682a5c@protonmail.com

To: u-boot@lists.u-boot-project.org
Cc: Anatolij Gustschin <ag.dev.uboot@gmail.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Petr Hodina <petr.hodina@protonmail.com>
Cc: David Lechner <dlechner@baylibre.com>
Cc: Julien Stephan <jstephan@baylibre.com>
Cc: Johan Jonker <jbx6244@gmail.com>
Cc: Shahriyar Jalayeri <shahriyar@byteray.co.uk>
Cc: Aristo Chen <aristo.chen@canonical.com>
Cc: Daniel Golle <daniel@makrotopia.org>
Cc: Casey Connolly <casey.connolly@linaro.org>

---
Petr Hodina (4):
      video: truetype: ignore the alpha byte of 32-bit colours
      video: make the alpha byte of 32-bit pixels configurable
      test: dm: video: check the alpha byte of bitmaps
      test: dm: video: check TrueType text on a 32bpp display

 configs/sandbox_defconfig        |   1 +
 drivers/video/Kconfig            |  12 +++
 drivers/video/console_truetype.c |  32 +++++--
 drivers/video/video-uclass.c     |   4 +-
 drivers/video/video_bmp.c        |  11 ++-
 test/dm/video.c                  | 188 +++++++++++++++++++++++++++++++++++++--
 6 files changed, 233 insertions(+), 15 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261016-b4-simplefb-a8r8g8b8-2dc70be64fcb

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>


