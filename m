Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD826606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aS1w+lN/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQ1DkqeN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C4F160B75;
	Tue, 15 Dec 2026 13:20:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iKgIa3B3oJRu; Tue, 15 Dec 2026 13:20:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DFBB760BA9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340810;
	b=HddEB/f8a/A4FqC+GZp29yZawcdzav79ocG7fWCsomrWCLHdZ6FFFq12escna9w7cr6e
	 VRr80afyaLj8GxAFtuJgM/17sy4YdWG+nzAe5SP3H0330OjSCrhjjXJR5qnLImpyaM1HM
	 a6zSSoTnaMYw5LtiUo2eZ3Gn/CWNuMaZoY4f4H15YOE6a87DAu8iiIvpQOuQYyhzbzOUn
	 /0WfUirD0nBWP0ks0CG5giIQjwf8D/dhRVlAXsuKxkSoG3Ak6ADejlMv3FUrVzJyS/bC2
	 4BWzK2iJFRF5IXmFGuMzoQu99NglOdyAqIbgqM+K+5I2vWFrMyhcESmIehNBcJyvmPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340810;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ijNXYaEFCbiLhbgku3MD04d9fpKA3YbwzYWSFYO1stY=;
	b=gGumjdHm3Tge+ZFm/0NyORYMzyRqblPCrt7o2cQHwOHi45w2BEj2lznmj7QzqgsbFpHu
	 zOa+4jaTg/rb1JxnqJHjqJUiHKSi+F1JT+opx7lULOzPx/TNl5ulzCQUU5IuAIRN5X7k3
	 IEqDa9uwIxDB9yTK1G6h7MXbTL0+/HPOvsELHFI5mpYjt2G8Z2pnYElQXweAnFKoq9BtM
	 H24zLcy2Kbw1o3MHAVOXr4Ks7Hz4mTBMCUInZEUf0c+xOLgTNZHLruiii+Ag892kRzz01
	 I12TjGmISWMsLSNPoygt4qMQuK2hVFN5eVqlVUVG2yzD6P5PPYiXq857mubsNM2VJqg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340810;
	bh=ijNXYaEFCbiLhbgku3MD04d9fpKA3YbwzYWSFYO1stY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=aS1w+lN/LweDGGXj2fn+wwIBo7SmVr2hZErHFyhN2Vfv/0wsU85OVZNRrM+vtOur3
	 CDYxY0R37oGrXuWp5qRQdTjBHYDNy24pfSGcNcXdfiyetGZiARw6pRLMm9Maa7bZTt
	 QkDNsQ4M0Vs/drQxMj+Bkx7vN4aJo/Y7aO6svzOTyWZnIJ16g99REgdtPy2eCBP+IQ
	 Y/7maI0AVZaPm7ce9Pbml+XQzVUWIpOb2GjrUAYPrJ7N4YihvoViBtgsTNYU5yZeBw
	 WyquCiF0T9WY+VGsTWNlTIuvArWrTXIlNb+ludzI8goGQhc932fkxcPuUl/qmEa0dk
	 5knkSi9i5arzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DFBB760BA9;
	Tue, 15 Dec 2026 13:20:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EA48105
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0C41C80C12
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UDpOmQt1kE05 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 52ADD80BA6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=iQ1DkqeN
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 52ADD80BA6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1CDFF6243B;
 Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8F8F31F01569;
 Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340626;
 bh=ijNXYaEFCbiLhbgku3MD04d9fpKA3YbwzYWSFYO1stY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=iQ1DkqeNhzbTMfnHozu+G/8RKJPYy/rxeuvZ0lZh7iVwXxo6pTytEfDugnKxgN0r1
 KvTXwIyulWxoAzAG6ztSy6ZkrsZqIwa0oROKKh1eAsW93J9UeJt9pFaThf1Av0B1Ob
 83S17pkqQqdC+LvJC+Ecuh3yeHir61s/DR79iBAVbQK+Jg16+ClJxe25OwI/YQymXT
 MN67bdRc2HsiPtYG2482GG1AD49Yf5yo62fksD/406/UPvgoh6RuIDUTYHldXPyel7
 3aQoXLAiQN/nnwnEDJqjcKst5V46NxtMTgbQyw73qqjJB+sa2IQWfWoSnXs1m5feLX
 eFQ9iGp1DX36w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 20B2F541A4;
 Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:41 +0100
Subject: [PATCH v2 18/18] doc: expo: Describe the colour calls
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-18-1e92e78a87d6@protonmail.com>
References: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
In-Reply-To: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=1922;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=Gjj0fGrm+3ZLIo+srP3ise6v1d8Gm3rRT7UNabrXOtk=;
 b=fWxWTklvQkDlEUc8pP/n9dtHUd2FxJmaY4PoocQJgnJzNtmSdrbqg3culOKNGhUnLGPf803YN
 ChMlZUOrr6QAmU9ljcXZOB56ub0wxAWYdmvLHwNW4Jvo4V7uk2U8fiq
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Add a short paragraph on the calls which set colours for:
- text objects
- boxes
- the highlight bar
- the background

Also note the TrueType console only supports black and white text.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 doc/develop/expo.rst | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/doc/develop/expo.rst b/doc/develop/expo.rst
index 413a0192458..3a2b4691fb7 100644
--- a/doc/develop/expo.rst
+++ b/doc/develop/expo.rst
@@ -75,6 +75,26 @@ A `textline object` contains a label and an editable string.
 
 A `box object` is a rectangle with a given line width. It is not filled.
 
+By default objects are drawn in the video device's colours. The following calls
+change that.
+
+Colours are given as 0xRRGGBB except where a console colour is used:
+
+- `scene_txt_set_colour()` draws a text object in one of the sixteen console
+  colours and `scene_txt_set_rgb()` in any colour. The colour is not used while
+  the text is highlighted.
+- `scene_box_set_rgb()` draws a box in a given colour. A box which is no taller
+  than its line width is a solid line which makes a horizontal rule.
+- `expo_set_highlight_rgb()` sets the colour of the highlight bar and of the
+  text on it while a menu item is selected.
+- `expo_set_bg_rgb()` sets the colour the display is cleared to, which is also
+  the background of text. It stays in effect for the life of the expo.
+
+The colours are converted for the display with `video_rgb_to_colour()`.
+
+Note that the TrueType console only supports black and white text, so colours
+only have an effect on text with a bitmap-font console.
+
 All components have a name. This is mostly for debugging, so it is easy to see
 what object is referred to, although the name is also used for saving values.
 Of course the ID numbers can help as well, but they are less easy to

-- 
2.56.1


