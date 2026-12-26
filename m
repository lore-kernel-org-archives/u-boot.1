Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2CA606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 20:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XrymIrUg;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=K3XCeDtH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8655360653;
	Sat, 26 Dec 2026 20:17:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tgJnAgrYMh8c; Sat, 26 Dec 2026 20:17:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 86BCB6060C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798316245;
	b=P9pArHAZkVDoinpBsOIv8tVUErNtZ2TT9q0PFLUBXm7sJdtbSLnU96Kjvi5OzBbrGDVj
	 Xfn024qMfTraRkUBaDbO2ZPOhAZWEyGmpVhkPOgBdLgdWIdi3nmaiRLzXFYTlSK9qeAsI
	 PXtSzD8IxbQDiXcZKJh6wst/vwcQsYKDusy8fd1A8DEKq9hsrxMqyftzrfZpHZQoSbfja
	 PYsd/b96AtYOWw4LRE/sfx/+hSQ+hWHpjvq7uvlhVIWPSm021ixw4kFIkWB3Cwl2O5OW0
	 89k2LEjfxHDuGyreWKK2ULGQATNdxNedwnoHLMpaKAeTPS1ZxZ8upJhjX6Pr7VX3uvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798316245;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WUQH5yo0oS5vMEUrB+45Xjozx4rpfACHWPF7uzB93rk=;
	b=NKJiOma8CyP4a73XF6cvnypSx4dhU0H5iBJNQ4AuaYHaQinuJC21+JFzV/9GGD9Rkz6Q
	 YIqePdtDqUZwWYcdVbLSyDCm4lxhONAzLn2+7/fYy2R7MeMSi/e4/py3lrp5Q7UdOaVEC
	 doaShd2Q/Em6EAP/Yf6MGNUmiglx6qI2mazWgHC8dAgIfPJ/46nxi9ZXsG9d8XsGPqEVr
	 NJhPGsdeL4t7vZRbBbAJ+4AQTDCy4DJtmzF1ZHfgY9hdE+LFFFPoyJHPYBqgpSEtH5qGW
	 hSpqIxKAMUcbRQ3kGBwIpr2Orrx14giu2bX202cpvjAVwo7ay+XWCs3/IMuL/3o3bSg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798316245;
	bh=WUQH5yo0oS5vMEUrB+45Xjozx4rpfACHWPF7uzB93rk=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XrymIrUgnKVs+zeUvHPxYu8wJwRL4S8/u/KTV8tH35FDS0R5G60qh0So6sLEA8FIR
	 53T6Jm/GaYcXjc2v5LY0KsZKOtTX8E/hT3TWckLBj8g4TwQq+6PyxO2FIS9pwGs53k
	 gwFGBw+H33g0O4ImGr1+slJn52n5J8ECz94122QTAAi7Z4g8tbxashlShgeWg+aZFL
	 cEj6bg6gdPfBTuViW9MbAEGiJIO7RlHtiuZ7cOlo0jdFcsQWRACMpep6q1PxsSvsTi
	 up9x9L/pRb0ix1qyLq/+fImWCEjV/GpDHZrDbCmjTXpb6bKk8tn9NSgRk4zgj6LSAp
	 vH1PNgMoW5D0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 86BCB6060C;
	Sat, 26 Dec 2026 20:17:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AC52D3
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 20:15:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 104E440539
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 20:15:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QNeyNe557ClR for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 20:15:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 18FE940526
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12b; helo=mail-yx1-xb12b.google.com;
 envelope-from=dickson.wu@certik.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256
 header.s=google header.b=K3XCeDtH
Received: from mail-yx1-xb12b.google.com (mail-yx1-xb12b.google.com
 [IPv6:2607:f8b0:4864:20::b12b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 18FE940526
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 20:15:25 +0000 (UTC)
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-68254272790so244707d50.2
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 12:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=certik.com; s=google; t=1798316125; x=1798920925;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WUQH5yo0oS5vMEUrB+45Xjozx4rpfACHWPF7uzB93rk=;
 b=K3XCeDtHoTgIRjWwhrUvU9d/KT8J6Nt5xTzDSFT/OVVDpF313yD4i5xYzOJ9CGpGIS
 bPanCPqY/IE2h+vWe3Nkom/Ib9sHyJxw5rntd51rfCzKNjoIbPaLVDcdQAXg5WqNXh9X
 EaH0Dvo96Fagmr/3h3cpHRWbUAEbhTq1swemw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798316125; x=1798920925;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WUQH5yo0oS5vMEUrB+45Xjozx4rpfACHWPF7uzB93rk=;
 b=gwkXfS1b2wrrukTEEqUN26BJPIeydmxjmWKwLz77rvZHnQovUGPh6AFMSMGmllcqF0
 149NP5UV/iymEgT8/2UigrwpwczqiKuw157YvPr+Bn7egVuMf+5JK4i+SLGw8xBi6kxv
 DNtkyo4+fQG9uiArd4cL6vk/UdEyy4dPEoHZQ3jEz/7QQNfWTWkozcyY66WNLqhuAth5
 UvLHWm5g+Fzh8mGhpCa3iUzCgFiTs+YyDLTFypJ35BGGBKDVEbHtutIoLqBpzHAdZb1H
 I4o4ZXNa4lacK313SMHtddsU1tutHdsAQKIcDs2lmY35xlkKYHGs1Y8ff8rUi+Fc3Oe/
 L4rQ==
X-Gm-Message-State: AB4q+uHj5VRaUZyB218+mV3fOQsUc+o0sd4/7oUhJ6JYHExv9zJo0eqB
 G6hoNEWO0O3iTZ8BkdN2ZDFlk6tvKZfkzhxuxSIUqyITunMHhT/B8OamZ476YwfPIgcqSbFbEDQ
 fZAOrd5T5OdAxuXPwxc8p+0EAEHmkqCwpOFxnlCBzFmWkJg/vvjJE7ImrKw==
X-Gm-Gg: AZFdTZcD+9mKHwdN9aYY3u/gw/id2pQiMaN1NL/D+G0WmdwBw819IXcCbFuIfcXyC5v
 Sz7V+YiMJQWsMAu5nIq7l0pRA0JWxw8ivPw3cI6gcCxwwIQMSxaJ4OuhLIgvkYlpl4hAawYAO2H
 ppvBQfe3VqF6exyOFf//Nd6HsnbKNQLJ07/t97K5Sj5Y4JKvcGlMCoXz8DAUvi7eWcqfrOi5fXL
 9BxrtipzxMtr9pQc/W1n4aRVd5bcpHxDNREVMyf+1iMZ3sEf9p05KtTUZkY7xb3ZGcuF3MMB6qN
 FdUwq6loRYnNdNUsCfOClcWDoMA8kuK52nQm497yjAVpgzXd9nY3AENxnKkxi4ihRpQ7V7pevi+
 HLRfN+2In13yX0j69lU6uVbAmMOkPeQheBb+xlD+l4yeratuDKTn5jP8ddJenmbw+a9rmO6NLol
 hOquM6cbBLkRgRGO9sVU5TFSCYlpTr+ztO1VxtAq+OPu2o7e5iW60VJHOpL4MkxPZ37/h/gFDyD
 8bUCmQyhqx7dWisPuUsPq35SK9XoXdW6MW4K0m0llv+oTC8bh7uKY26grD2
X-Received: by 2002:a05:690e:1387:b0:67d:b9c2:3d39 with SMTP id
 956f58d0204a3-6820ebc181emr3193360d50.97.1798316124689; Sat, 26 Dec 2026
 12:15:24 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 26 Dec 2026 12:15:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dickson Wu <dickson.wu@certik.com>
Date: Sat, 26 Dec 2026 12:15:24 -0800
X-Gm-Features: Aa3M54pb8CoyAJiOXS-fwm3-mPCfrN2eBE6xR0R5GO6YB6osgxXnYcNMmZ1uw-I
Message-ID: <CAFaZ9ervMrkqcSRFk2v3pG-_Sz=r4Jq42VhHgfGgbhtonc_wZg@mail.gmail.com>
Subject: net: nfs: a file loaded over NFS can overwrite reserved memory
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, jerome.forissier@arm.com
Content-Type: multipart/alternative; boundary="000000000000ce71ba06638f19c5"
X-Mailman-Approved-At: Sat, 26 Dec 2026 20:17:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ce71ba06638f19c5
Content-Type: text/plain; charset="UTF-8"

Hi all,

When a board loads a file over NFS, U-Boot writes it to memory without
checking whether that memory is reserved. A server that sends a file that's
too long can overwrite U-Boot itself, including the control device tree
that holds the keys for signed images.

This is a bug report, not a patch.

The cause

store_block() in net/nfs-common.c copies each block straight to
image_load_addr + offset. TFTP and wget call lmb_read_check() before they
copy, on both network stacks. For TFTP that check came with the fixes for
CVE-2018-18439 and CVE-2018-18440. NFS doesn't have it.

Who can use it

Whoever controls the NFS server, or can answer in its place, while a board
runs the nfs command. Boards that don't load over NFS aren't affected.

What I ran

Sandbox builds of v2026.10 and master (af98660d), with a fake server on the
other end of the sandbox network card:

- A 1 MB file over NFS overwrote memory that bdinfo lists as no-overwrite.
The same file over TFTP was refused with "trying to overwrite reserved
memory".
- With signed images required, an image signed with another key was
refused. After one NFS download that replaced the key in the control device
tree, the same image was accepted and loaded.

Limits

- I didn't test a real board.
- To replace the key cleanly, the attacker has to know what's in memory
between the load address and the device tree. My fake server had an exact
copy.
- The sandbox runs above used the legacy network stack.

To reproduce the first case, pick a load address just below the first
no-overwrite region in bdinfo and load a file that reaches into it, once
with tftpboot and once with nfs.

Recommended action

The same lmb_read_check() call in the NFS store_block() should cover it.
Tom and Jerome have my test, and I'm happy to run it against a fix.

Reported by Dickson Wu (SEAL & CertiK).

Best,
Dickson

--000000000000ce71ba06638f19c5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi all,<br><br>When a board loads a file over=
 NFS, U-Boot writes it to memory without checking whether that memory is re=
served. A server that sends a file that&#39;s too long can overwrite U-Boot=
 itself, including the control device tree that holds the keys for signed i=
mages.<br><br>This is a bug report, not a patch.<br><br>The cause<br><br>st=
ore_block() in net/nfs-common.c copies each block straight to image_load_ad=
dr + offset. TFTP and wget call lmb_read_check() before they copy, on both =
network stacks. For TFTP that check came with the fixes for CVE-2018-18439 =
and CVE-2018-18440. NFS doesn&#39;t have it.<br><br>Who can use it<br><br>W=
hoever controls the NFS server, or can answer in its place, while a board r=
uns the nfs command. Boards that don&#39;t load over NFS aren&#39;t affecte=
d.<br><br>What I ran<br><br>Sandbox builds of v2026.10 and master (af98660d=
), with a fake server on the other end of the sandbox network card:<br><br>=
- A 1 MB file over NFS overwrote memory that bdinfo lists as no-overwrite. =
The same file over TFTP was refused with &quot;trying to overwrite reserved=
 memory&quot;.<br>- With signed images required, an image signed with anoth=
er key was refused. After one NFS download that replaced the key in the con=
trol device tree, the same image was accepted and loaded.<br><br>Limits<br>=
<br>- I didn&#39;t test a real board.<br>- To replace the key cleanly, the =
attacker has to know what&#39;s in memory between the load address and the =
device tree. My fake server had an exact copy.<br>- The sandbox runs above =
used the legacy network stack.<br><br>To reproduce the first case, pick a l=
oad address just below the first no-overwrite region in bdinfo and load a f=
ile that reaches into it, once with tftpboot and once with nfs.<br><br>Reco=
mmended action<br><br>The same lmb_read_check() call in the NFS store_block=
() should cover it. Tom and Jerome have my test, and I&#39;m happy to run i=
t against a fix.<br><br>Reported by Dickson Wu (SEAL &amp; CertiK).<br><br>=
Best,<br>Dickson</div></body></html>

--000000000000ce71ba06638f19c5--
