Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523FC606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 19:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nirKKSmB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DhnM5mi5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DE01406F0;
	Mon, 30 Nov 2026 19:32:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2PNsSfgq9C-2; Mon, 30 Nov 2026 19:32:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3F988406D4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796067141;
	b=RhV8Pbi+lraiczaAQ7zP6ZQ26CeBr50t7jG8wotX959BB6+/kfaf2aaMcEOLJ0DXKRPX
	 zueLD4tzIQbymfUD9LhgfKmCX2VI15bBrWfLG/dryU0ned/5/yvQU9vHL1QHU/SL+1KlP
	 yO2ljYfI6QhbvOpgWzyA6UYwVR1gwHrwl6huVdxXg4y5DGTHGvTXuc5kJu6H/yk4GPhCl
	 U1fiy8CoqjKbKxECULqV/SwJ4qijVuGsnKglIjeFNnjk+38JwZ022TLRqt3huUzke76Bl
	 rzlGQrte0+Ofsld48nSVfJXqi4mGx9N1rjvknQOjv9S926fKgokxKZb3Vy4dViMcFkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796067141;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=M47ZjXUmlHbZIN4ZMuveUBsP1X8PQRK7XJ4oq3ZP5fw=;
	b=WIsC4s+50TLCOGOtXNBhxxnSeydC9B63Oi8Lbf7j6WX82nr6OOLdHjM6yU2p15PPdS2i
	 FraVcZXh1EwqDHC7cBMEgMs+AgwyQjV9zaj0DUzECK8stET3rgo/k6ztPeyVUB7Io18WH
	 7Xa8VqM9q5JVIWxkRX2v51PVRKzZBsFWN8hej2MG8tEbOX51X86jmdETKImGLtG9hbgB6
	 e2AjMS+qyeej0ff3mL0oR896sJwLlOLZ7RpLLgY4jR5K4ScNpK/jC8mdhGkDU0mR2dOou
	 YcgBCScMWe0sfUiSGbELwpz6grxH5s9DqHxcKyoxrRQ8TgDlWpUXps5e/EcbFWlVZvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DhnM5mi5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796067141;
	bh=M47ZjXUmlHbZIN4ZMuveUBsP1X8PQRK7XJ4oq3ZP5fw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nirKKSmBkQwfyFJO10EY+caQJocGw/c5G2QaBAeOv7XmUWbWPvWFvMZoNOCvI44f5
	 wA9X8IcRyD9kt7c33T0EHSKwhS1L0vOuUHm4zbdouYxVJZXDMn/H0Ja4q7TefUmL6b
	 smBbKPi+5LvFPdxQzAW+FKlJqXRU2Ldz/1V1bpItXx343bmVdWUPjV53YdA9ZXW38H
	 s1QHWiJ3LyQb4omVOYDLxQkDYHLSKbYfi6Zmp0Gwa9LKL1lB//C4Aq4ErEDWlvtsiO
	 GYIqyVkzWCsXf9burt25kQtfHDj+FnZfh6CjtXLLME9x/qKOxC8a1OOhRex3DBy68s
	 lYxHes+WAIHHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F988406D4;
	Mon, 30 Nov 2026 19:32:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E5B0325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:32:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 40552406D4
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:32:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id anwxRMTYciqL for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 19:32:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9BF0C406D0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::7d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::7d; helo=mta1.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=DhnM5mi5
Received: from mta1.migadu.com (out-125.mta1.migadu.com
 [IPv6:2001:41d0:203:375::7d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9BF0C406D0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:32:14 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=OLI/DihkkSjFMFaIRuTSHIdwQCM+P4HNtZXv+th6WqQ=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796067130; v=1; x=1796671930;
 b=DhnM5mi5PiOOxxesmx9+m2UOd+wW0P+tPi66zS1fqsqeStBUHznmg4vNjFLNhY0K3M57/zY4
 PVtQefQEtlnrcrefeVT9NRlf8Xk5O0YXxQHEKyTXSinxEj+/7ZD4bk8RpqkqowwfRs8T6Hv82i6
 KNWtfmbCmw7C6yavGr0vBoTY=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by mta12.migadu.com with ESMTPS id 1eeb217000611257;
 Mon, 30 Nov 2026 19:32:09 +0000
X-Mizu-Trace-ID: 1eeb217000611257
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: u-boot@lists.u-boot-project.org,
	Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, Tom Rini <trini@konsulko.com>,
 Christophe Leroy <chleroy@kernel.org>
Subject: Re: [PATCH] powerpc: mpc8xx: remove unused I2C DPRAM definitions
Date: Mon, 30 Nov 2026 19:32:05 +0000
Message-ID: <179606711380.265470.11940858677568385545.b4-ty@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179585333468.377168.5944554103549100837@jaeyeong.cc>
References: <179585333468.377168.5944554103549100837@jaeyeong.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to next at u-boot-ppc, Thanks!

[1/1] powerpc: mpc8xx: remove unused I2C DPRAM definitions
      https://git.u-boot-project.org/u-boot/custodians/u-boot-ppc/-/commit/e4bb727f3bc6d746b1a3479d94fa05b8255b2331

---
Thanks!

