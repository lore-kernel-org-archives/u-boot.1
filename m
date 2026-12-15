Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93906606A688
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zKqAmk05;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5BorOtD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73598406BC;
	Tue, 15 Dec 2026 00:45:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w6jiz0F7Wd4C; Tue, 15 Dec 2026 00:45:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B6FBA40697
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295525;
	b=C3vV12Xl2eBclLkANd/LA/2abGwPo+jOSP9rapZbSkBWEctFJc5PI/rUPqt+lHXMdBXz
	 gmGNaEoh3/+ckueo5Gq3P2vwHniyhFjugY5mrYvEqa+7J1KtYo79A0mfnwUF6ONl5MX8r
	 4QJ1AkHR7JPnJvNeXwwJrMXQ5p3X6PttQWZtx7k7qoeGnjeXQVV8iFOSgmTRVEfIjKKR7
	 F8YHg7XPS+MlQCVOvnpobbFwaRfIIDcHf/bhz9N2bIE4mY0iCFcZSbUdRoDuHfEl1d4wc
	 GjjBIciUeASwULIrnNIwGNhordI7CWF0XhFBHo+I1fbNEHedZW9A219P7oT0H/cGUSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295525;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=GdXlfYi5RT8AvJ6AlKLhYMXpEVyMn/dNEqT3odOCPPM=;
	b=eCE0H2S6yIyLwN0PMw7ZbmBcgZAzrZsybYb4oveNMFussDl/0tiIWbSIu3ubsh+fT0WP
	 FsIOYH+oPlX0Q0tYbLBAeABElJngRJLjA6KtLXl8tO+SAgMUd33VSYQr4J/yR4o7ru6nH
	 XDXN5Atjci9WbIbk9F3MIfzPftGZHklx0RjJugUGz4jZlprWBtMo38DtDrlzonyMxybDf
	 FaazVuTWbMPEEU6GUVmnWySdesmdW5HyLkjeICszAnTn53MVnyZjKvs+/nZH3KDasowZT
	 vjJT+bMt5YKOdt0ZKR1HUxU4FR6eMpkdhs2T8O4+fDnkEQK3wTdSdeQnn5TrGMauZiQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5BorOtD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295525;
	bh=GdXlfYi5RT8AvJ6AlKLhYMXpEVyMn/dNEqT3odOCPPM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=zKqAmk05jFKL0Ji+KLeIu0H4gzvU06f07wC+4REG+SzbBpNRzHI60ozUXzuf5T5aA
	 5rM1Npz+dUzFjbED8OBcDXPdpG+dtMdclj9h2SVLym6E6+Jxvru4oR+IJcdmgSAQpt
	 J+WVx7yLat0cvxcgx2HlPO+WqpMSmgCmgWQGQpY0Pu87LdztzMINDBRn3O72n5W5md
	 +rVvI/seGG3DBv/v9XJJs93iOeEWj5Owu1+oasKS6VUJWJpQnTqJru8vz/n63hgFKP
	 vF6CwkqKUDKkSFr3Ht47NmhAZx5ckMkm4/h0hMh4bATck7C/aPcULGdzyHeqTUwcHZ
	 qKmRz1xOZhzfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B6FBA40697;
	Tue, 15 Dec 2026 00:45:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A44831A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A11FA40563
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mkfGIyI-yhJP for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 02DFE40569
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=F5BorOtD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 02DFE40569
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 404C1452F3;
 Tue, 15 Dec 2026 00:43:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 858881F01564;
 Tue, 15 Dec 2026 00:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797295394;
 bh=GdXlfYi5RT8AvJ6AlKLhYMXpEVyMn/dNEqT3odOCPPM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=F5BorOtDQOtTieqpzzqTISKRkxP2oPNRNXuVl6GwR8FMZgO87UZioZ8M609qQGK+D
 d6LwG1YvGz9Z69QpzVIYSWcQCXh2f2JVwHI4gB1xuO6zXdH4E+POJxEcL0XnTn0wrI
 isbIGV9H4qkEFbfkYhUvsHP42ugKA6mQv0+Dk5Q6l3cHGeAxIrW/ODI8bAwmj/j24a
 lnEtyTRk9v61DTYAMReDjJZeBSmybqAeOZCDJlhN+4HdhXPs46du/Aa/+d5lzEDOfR
 oOxBdf8zzrs+KrL/FW21Pb03Emvd4LOAVzRhm1j32uGGu+amV7ygmFd9IRnnO8tdoH
 wbfnwpa+mSzHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1611953E59;
 Tue, 15 Dec 2026 00:43:13 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 01:43:11 +0100
Subject: [PATCH v4 3/4] doc: button: document monitor subcommand
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-button-live-monitor-v4-3-c525e7dfac94@protonmail.com>
References: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
In-Reply-To: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, David Heidelberg <david@ixit.cz>, 
 Simon Glass <sjg@chromium.org>, Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797295391; l=1893;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=xRlDui7Tq28JnaSKmYEZCVKgVDxqTYXMVUBCYddjmfI=;
 b=I2yT69zCqrbe+joUQ0zbR7dwWAm3NhuNV8fglPGfdNpHwVqkW5n791A+lia7+c6N1ikBhi7OF
 t5BM1hCgHsfDch29yXOBRAhHzfPtxWs9yr9w0MzuBeQSytpcCME67xO
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 00:45:17 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Add the monitor subcommand to the synopsis, description and return
value table of the button command page.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 doc/usage/cmd/button.rst | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/doc/usage/cmd/button.rst b/doc/usage/cmd/button.rst
index 0b58b91e8da..bfe927855a3 100644
--- a/doc/usage/cmd/button.rst
+++ b/doc/usage/cmd/button.rst
@@ -12,6 +12,7 @@ Synopsis
 ::
 
     button list
+    button monitor [timeout_ms]
     button <name>
 
 Description
@@ -43,6 +44,23 @@ A list of all available buttons and their status can be displayed using
 If a button device has not been probed yet, its status will be shown as
 *<inactive>* in the list.
 
+To watch the buttons live, for example to check the wiring of a device, use
+
+::
+
+    button monitor [timeout_ms]
+
+This probes all buttons, clears the screen and shows a table of their status
+in the same format as *button list*: *on*, *off*, *<inactive>* if a button
+failed to probe, or *Error* followed by the error code. The table is redrawn
+every 100ms, together with the time left. The console must understand ANSI
+escape sequences.
+
+The command ends when *timeout_ms* milliseconds have elapsed or when Ctrl-C
+is pressed. *timeout_ms* is a decimal number of milliseconds and defaults to
+5000. A value of 0 means that there is no timeout, so the command runs until
+Ctrl-C is pressed.
+
 Configuration
 -------------
 
@@ -61,6 +79,8 @@ The variable *$?* takes the following values
 +---+-----------------------------+
 | 0 | button list was shown       |
 +---+-----------------------------+
+| 0 | button monitor ended        |
++---+-----------------------------+
 | 1 | button not found            |
 +---+-----------------------------+
 | 1 | invalid arguments           |

-- 
2.56.1


