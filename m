Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173BC606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wlfkYhoN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3zHgHHe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E96296066B;
	Sat, 19 Dec 2026 14:11:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FQiDFwq9ntOA; Sat, 19 Dec 2026 14:11:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 395A860663
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689469;
	b=WgpsSsLLts16jgWuw6RbBVudhzJRfpnPOCB7loLnJpghJkMAh8D09bHufac/0oOGofyU
	 ggURt3qRraYPjV8mNAHNbzMSJ/31iAvAbaHraSGYBJl1RgK73Fid69vIA9NuK+utzoT3Q
	 qa5Y8CqnKRtH3F3yx/wvAlcmTjPQ1MvgLln59eK9Ylw/6Mue25ixhTv6VTau+LBhVf5gi
	 5zt5N0KnyhsttXDuRM5nk95GhYqac+ioTBr8gdpORzvcAlchGNFeRppePNkqcuq9R9wsj
	 M5iISo4epnBrqb8SCiRkJ3I1wSTV3OYyQWjl05XV0CLe/+Im9YgVgwlXAKgn7vpJnkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689469;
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
	b=RHYTn1+2nCKg7FX++tcH1EFh2aTmvroeFl5yAMI1bKVSMO0OhqG5qInXMvENIvZLW6cj
	 DbaXpETU+Zc8+P2VAxHhNq5txKSOcK71VRcIvBYoKkw7R1qbES0uO4BxkbbTGGf7xKwTg
	 t18UXMWxiO/h0sHcOkBuvBZG1Ea4F78+MMD3qUcYyreHjb81zefc7sLGmkWdfDz7zn0NR
	 x0lpLwMASWvc9UVtD2Gkm7Q+mMQgAYTU8LMHZVAK85mSihFWzMlOCdN/R3O4YF+C9/GyT
	 g7Z+lMF3YKt1cMZSJDYq6/rrCUDNoo0ffQYyE8zaJqbK5IpcGwfOPsUHgrVxcZ0HunQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3zHgHHe;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689469;
	bh=ijNXYaEFCbiLhbgku3MD04d9fpKA3YbwzYWSFYO1stY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=wlfkYhoNeYd0HEYRgf9cdOgUYDPB6kW+QuQ1GRhxwmNzgeeh18aX+OZ5RUYqVZq62
	 Kzq5H9qibDIPDwT05uclf7CEHV+TGMhzoLmqmIZzB6LEzy8k7VNo4qgR7GwUIFBUuN
	 c6ufbqP5Gn9RnlrtU3RhPsCmXBIw215ErgCUnlG/UIE59yvDeHiCdWY2laQ8okRJii
	 DrU42m1lbnP9KmduXLDLWPNmJfwdzMmEfMfw8zZRrTDXF9jWzP4ImQzkNS7zwlTc06
	 BPD6B3y+EZu6HH87M3H460HM4IUSWKGuYmtlQsBX9jJrqfLRsW/cnRIYXYu2ACiDu1
	 Tup0fh2y16BHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 395A860663;
	Sat, 19 Dec 2026 14:11:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B7506C6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9DD3D6068F
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oww-YEu6kNdp for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D1A7660675
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=D3zHgHHe
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D1A7660675
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9BB23618E9;
 Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CF9B31F000DB;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674372;
 bh=ijNXYaEFCbiLhbgku3MD04d9fpKA3YbwzYWSFYO1stY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=D3zHgHHeraMbq3p2vN/kBS0rD+ynWvzLBqBHMZnHG806T6JOb3aldN/XZyXQkABt9
 wHFtSaLYEU3188uWopjDB1lwW1qF1Mr2b2QTLyZQjrF78Rd1IEHnKBGdJUe/AYbmbf
 lqugeq6Wx1MNApNqF5+ovlah1D5tZk7yAGzmkO9jyf6DgxIX7YiTBFfwmVOd6fvTAo
 NfjTaqPsdS0w4WkzxmfRsoi2Zm07SR24XTwmTSZVDLbtSAVwkkCzfGDKQ8yhyRFEMe
 AjCoQCwQFZD6kyoByQlBAa+ZJiFyZ2L0CI9zvgkfqkd3LD1JnXo26WMuzqv2cFowUL
 93YTqFFgdsc3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 63120557F1;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:36 +0100
Subject: [PATCH v3 18/19] doc: expo: Describe the colour calls
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-18-c48543035f45@protonmail.com>
References: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
In-Reply-To: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=1922;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=Gjj0fGrm+3ZLIo+srP3ise6v1d8Gm3rRT7UNabrXOtk=;
 b=8jNKVjL1h/8i2LWapFpKVQG6pzZv/RD1l5Z6yl+Mw6iNyZZnNcfgXi4JQz9w+Lo9EZO8FTzFx
 IC5jv8rz8lMDpkOz5tN0Gb/GUgPqMVfSRLTbM7jVS8fcV8aZ5RUzaCp
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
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


