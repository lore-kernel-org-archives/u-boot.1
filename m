Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B74606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 18:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MWCsHx8c;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=LGZpbtgE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 54FB180BBC;
	Thu, 31 Dec 2026 18:59:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nNOpwCsAG_8I; Thu, 31 Dec 2026 18:59:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7955F80BB5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798743560;
	b=jXDWy6zBpBWo6q0FdSTbIFEwX9WaC27W7QVPWBIJ6Ar5h9KlE27X+F0vtcn0RTAFczZp
	 REuKyrR0GA1tIb/p4YodkOW6M67yO7f86/vRckEKwkYYfWvYxsHWXQcMX/jjRrLPnEfTc
	 2xeGlwzk6tTxD1cmI7moBwN0Stsd+WuBPZ+O4XmYvnetIwhnqOnauKwtOY6R0hAlK5Kfb
	 3JiE3Ppe9qgxlSv+vnfqF2N+CXTNnF+hhVF/QnQwz70kXBHcUuaXcMPA4lo3MYRVB3JLG
	 71hv7GtnFH4hhaKSbymjlsmv9D7Zq1TwC++g+JS/+sYD4jFVWqI18Y2WmLpgwz/YODw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798743560;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WcTadz995I42438YXQXSyiq8js22kLGm9RT/MirVk/c=;
	b=aVuY3odAE6yar7ReWImA52cpyS+vt6yoKmGs6Rt8pT8y/LtRVNH6wvLTkW0smGvOhwLn
	 J6ux29K53ivUPQ5GoNewFureHo5Xwsh/aDbQuVshMgMLk64BIfHEIJnHm35/+LnuAvEPT
	 Dczhvi+kA1hiKB5jZaobdijz2O0S31zoJ5othsKSUOeVwTZMGr0m9TqjuwguZCAB4xOPk
	 lZ4tm5N18ucwqmHCzBOXpjhhaoDurnoor5tziyrSLz7Y2LRrI9QZF/8sOLJBQXzGhrCD0
	 1xmcf3u6lOoNjUhD67/hrWDelcFZcT5U4D1KhA9TbOqA4fLHW9BBbnU1b+05MjQCAFQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798743560;
	bh=WcTadz995I42438YXQXSyiq8js22kLGm9RT/MirVk/c=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MWCsHx8cum6RyLlhb6hsv7HSy9dVrn37Njzjg72Zsky6GKky/2f4N6KlRXVaJicn6
	 Zp5r/2FwWaSBeVDhSIIlUo1dEoPHNjecahD1m/gvIa/db9o/FoOj71K/vvYNvGLZ6q
	 X7mFflBp3yQlDtzbO/qRSEBy+iDPHjy/IfkvEHrJwvsqR9uWDs/ho5OinkiWxbqdkh
	 JX1J32aJfYyhV7RzQZgsEAPawTnjhmCY094Ee27Qt4RvmOfCv9PiR/RvSb5aVHuWwi
	 NejYbx6fLgIINm858ZXJEPdm8ymTgk0n1l2uGWqDZsY5rgPonge+/1Bwi3hcOKAZva
	 2kHrNQ75bhiHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7955F80BB5;
	Thu, 31 Dec 2026 18:59:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CF4CB3F3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 18:59:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B3B3560757
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 18:59:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZUe6GcTUffXa for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 18:59:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AA6036071F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.171;
 helo=mout-p-201.mailbox.org; envelope-from=marek.vasut+renesas@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=LGZpbtgE
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AA6036071F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 18:59:16 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4k0bp83vGDzMlkq;
 Thu, 31 Dec 2026 19:59:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798743552;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=WcTadz995I42438YXQXSyiq8js22kLGm9RT/MirVk/c=;
 b=LGZpbtgEymzDJzeMe3ibQsQ9nhhKx/Rd6xXuUZxcqn7P7edXL+daWsnHm8CcdXQDLco8U7
 4W8Syvrw2Lk7nNn/N84/pcyr+LWT2wgapH1GFhAxQtSKfUdCfWA1HSZoQwPisz9oBq/2X/
 7bQ6/vvqk7ix/TAgjPjUSt4rZTXP0RROMthDqbO4gmCjjaAGcVPGlfAgTriKDkI1DdBMEu
 FbS8zNOkd9IIoklBaJ4qYNf36RU8ifExK6cdrsDI+NBh6u8QWmBczgkNUMh3LCiz52MyI4
 PTmbO951OjIj+r017jI3e5eajjJOioEBb1EIzisWGPRDvfS/QM4QtMN/zcgowQ==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org,
	Tom Rini <trini@konsulko.com>
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>
Subject: [PULL] u-boot-sh/next
Date: Thu, 31 Dec 2026 19:58:52 +0100
Message-ID: <20261231185902.303941-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 725a63251b8e8788ee0
X-MBO-RS-META: 8h5xcdj9ot1i61k41y3yyzsntz7d1mpx
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 4e1287c78c94482dd492405e7cce71df8aeeafde:

  Merge patch series "expo: Add menu section headers, wrap-around and colour control" (2026-12-30 15:09:07 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-sh.git next

for you to fetch changes up to 27a2ea846638f9487bd7c89d5649e2c35e76f8c7:

  arm64: renesas: v3msk: Constify driver ops (2026-12-31 14:54:28 +0100)

----------------------------------------------------------------
Marek Vasut (2):
      arm64: renesas: ulcb: Constify driver ops
      arm64: renesas: v3msk: Constify driver ops

 board/renesas/ulcb/cpld.c  | 2 +-
 board/renesas/v3msk/cpld.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
