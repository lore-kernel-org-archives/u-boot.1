Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33FB606A334
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hAltfIZN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyEpm5Rz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92B7560ABF;
	Tue, 15 Dec 2026 00:45:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NWyvgHxBBsEk; Tue, 15 Dec 2026 00:45:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A2D7060ACF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295533;
	b=KuheUSWGR6CJEe+T+XL6iWJoJuWcjKT6st+kUgMXuk40mn0/Ij/14mOQ654s5JdQQTPg
	 dl5D4XkIfE+d5fR6BTwJq9bY+a9X8PO65q9a8+eI+RQYoPBpqf7yi1W94HyTOSZUuOfj4
	 tSkP1zEgvd1XBVHh7HhNGdEFgVoBkslcybPaVGowP/tfCwifGuUqKf/Z3sd7JvSjGOg27
	 X3CSDTt4FmbkyR+g8tYRNBLCHSI9A4p5/FihLf9mscfAyrmun1zRIGDFCdNXlnd/N+uyH
	 fsJGbWpOczDtpDL6sQeH6XmIaCY44QINYLJXyaA8sI2mdhJPPO9/V0DlkIj6/M7pxXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295533;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=CJFL5BKM5jMNN98nfNxM7YsWf6LLoTxHJYdrlAnIL8k=;
	b=jDwVASlf/4J67U4ZbAwUNfnyZfwaaRFtS64z0Dd2MLu12WYvokMRMktmElc8evauj6A/
	 a6tHk//seal4+/kGN/hydYQWpIxq/J+HnVldVXnerBKxukFEzVvzCMuwLoSnDoU73+nc0
	 OxwvGO5/4BBH50H16Udzhj4Z49sxl9+uquWzxfEqJx1ZlLSZI3JP2L7Tkr7+RUlA8AIhe
	 tDtkdLkaQ8mOOwENjZzSuAPN00qcWWUMSlXDVWnF8zvn1lhRdimeMQLvG2k0szdp+mWm/
	 JDumZ8EQdUDjL0hKJQ8evAnxAvLV+dd14FgRbLjRBO4dDvvf04tdjJFFv80t2xdyR0g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295533;
	bh=CJFL5BKM5jMNN98nfNxM7YsWf6LLoTxHJYdrlAnIL8k=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=hAltfIZNR5EdMQjUGg51CBSEznXJFeUTNt+/gzIrjxMdx7xa7SG8HW0E/w7YLjyN0
	 zvyuOiATFjBKyXgBLICeHX6UYGt4/NT9kOMm96dqjh9gn70ceiS6hWiwC67acCshRe
	 voTzqYZnoRIahyDIgplZY9ofO3RjhQOtdrgbNwdJQCNHUG6Cu69GZZr2r8pGPDp8UH
	 RtKCIms+/Mh4J35EohlCk7K7OeshOE4cImoZHdervYeKbyXlEx8VlwK1tT1HwzDoev
	 1UfVXbJYogHLyrVUvxp78t4/hCqNx/9Q5PUPTvD/bf/J2Gg2zEGGgMeKeqw97F+m6J
	 P1N6ntU+sUGrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A2D7060ACF;
	Tue, 15 Dec 2026 00:45:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 166BFD7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F066740563
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NBwljfxDvs7Q for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 05FFA4056F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=nyEpm5Rz
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 05FFA4056F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 63644600F3;
 Tue, 15 Dec 2026 00:43:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8F7C91F01564;
 Tue, 15 Dec 2026 00:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797295393;
 bh=CJFL5BKM5jMNN98nfNxM7YsWf6LLoTxHJYdrlAnIL8k=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=nyEpm5RzXS3Nwvnehd4BWos4HDjj1IMOthjs8w4okLyf4vnYEmSII0T+uv6FGk6re
 n4LjCaaBg8Xe6DqCoRVAsmXPnyPOluFhzf2B9f30Kpj67zr4HJgJBOXf9cuGd8WYuD
 6m2arQoHqS28fCvxsFqWPJ1VNqxGFLlqHt/z7u3GJ8/mkYk8K9BJqMEbvyhmu3zW8Q
 YzlRH/Pezau932Yyk0blUQGVWPRkv2X8fLRK8oNB4Pe6YAMFBo8NkWWATEQymCtlGx
 zMiEgiJ6zBsCXt8HeUvvH4tUx8OK6SAcdEi9y8yUY5quUhzkF5/EDk54l7twF7jSHA
 MM+4KUNm0lxVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E584153E51;
 Tue, 15 Dec 2026 00:43:11 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Subject: [PATCH v4 0/4] cmd: button: add live monitor subcommand
Date: Tue, 15 Dec 2026 01:43:08 +0100
Message-Id: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOywrCMBAF0F+RrB3Jy0Rd+R/iIq/qiG0kqUGR/
 rupIgja5YU7586D5JAwZLKZPUgKBTPGrgY5nxF3NN0hAPqaCadcMUo5WAn22vexgzOWAG3ssI8
 JVtpy7VdKOqtIPb6k0ODtBe/275yv9hRcP2pj44i5Ht5fy4WNvc+ImBopDBgow9dCBs0a67eXF
 GurNXheuNiScanwL4vRSYsDBUplI7WRRlv21xLf1vRfolpiqYSVXjjnmx9rGIYnz+hcXGsBAAA
 =
X-Change-ID: 20261002-b4-button-live-monitor-87b27d864cb6
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, David Heidelberg <david@ixit.cz>, 
 Simon Glass <sjg@chromium.org>, Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797295391; l=2458;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=5gfaFLEg3umq5/XC0IfpcyRhoosbdbGBdgfAR0ilS6k=;
 b=haEEAh6mojXM8PGUHk80PoUFdYED0PTH47sAqrJOcvJr+1ft2ccr4u2cEGW0jNEAVQzXv3fRC
 jhhL+Kf38xqBZ8BX6CWPesd6Fe6jzEVioPPVtN4+DcLSezGZvDyPSLX
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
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

'button list' prints the state of the buttons once and exits, which makes it
awkward to check a button mapping on a phone. Add 'button monitor
[timeout_ms]', which redraws the state of all buttons every 100ms until
the timeout expires (default 5000ms, 0 for none) or Ctrl-C is pressed.

Patch 1 moves the state printing into a helper shared with 'button list',
patch 2 adds the subcommand, patch 3 documents it and patch 4 tests it.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
Changes in v4:
- Mention in the docs that the console needs ANSI support, the timeout is
  decimal and what happens on Ctrl-C
- Test the state shown for a button, on and off, not only the labels
- Test that Ctrl-C ends a monitor with no timeout and that an invalid
  timeout is rejected
- Link to v3: https://patch.msgid.link/20261013-b4-button-live-monitor-v3-0-3563b4d3ccdf@protonmail.com

Changes in v3:
- Split the show_button_status() refactor out of the monitor patch
- Reword commit messages: mention Ctrl-C and the zero timeout
- Link to v2: https://patch.msgid.link/20261010-b4-button-live-monitor-v2-0-004f47a4a7b1@protonmail.com

Changes in v2:
- Add Ctrl-C handling. Timeout of 0 now runs until Ctrl-C
- Use ANSI_* macros from ansi.h and plain \n instead of raw escapes
- Share state printing with "button list" (on/off/<inactive>/Error N)
  and probe all buttons once before the loop
- Match "monitor" with strcmp() and reject an invalid timeout
- Add documentation and sandbox tests
- Link to v1: https://patch.msgid.link/20261003-b4-button-live-monitor-v1-1-6a2934e71fbd@protonmail.com

To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
Cc: Petr Hodina <petr.hodina@protonmail.com>
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>

---
Petr Hodina (4):
      cmd: button: factor out state printing from 'button list'
      cmd: button: add live monitor subcommand
      doc: button: document monitor subcommand
      test: button: add test for monitor subcommand

 cmd/button.c                 | 104 +++++++++++++++++++++++++++++++++++++++----
 doc/usage/cmd/button.rst     |  20 +++++++++
 test/py/tests/test_button.py |  47 +++++++++++++++++++
 3 files changed, 162 insertions(+), 9 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261002-b4-button-live-monitor-87b27d864cb6

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>


