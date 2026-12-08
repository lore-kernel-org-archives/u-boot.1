Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D205E606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p6rNHvKX;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XC7u1pGk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 080D860AD2;
	Tue,  8 Dec 2026 15:53:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DiB2Bg-bop5S; Tue,  8 Dec 2026 15:53:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EC3E860ACC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796745221;
	b=ih5+gZB9n3ljk8fZlV07qkKhvpJntEky7T1kjZIYqLD18MHGc25x0jT6eRrm22qMQj4J
	 hhUex0kYcPqUIbaS+dg9FSNWFK06Dx3CxjZ9qfCCGMnq2+MAzKNih4jpASk0Ydw6Yb6cr
	 XpnU1H5Fh0FmhKfKKrzhnN8gxS9vSZOqO+4XXA4OKYzxUoUlimTuaukhNRmF3qoYrbef+
	 hWPJAkXmhehQce0CmFVOyndFxpwiBj+/LNi2Pu8gVVyv7odRyW98RTbysCmjnM6p1Cck7
	 bcHl2wF2Av5ddowbvZqjg6uFleKlfDc9oKTqI4OZKzw1hlylkOMpcSbUUCD3LWrvVmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796745221;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=D0lUF4mZfU52gJb8cd5k4t044dWbUvdyGtXntFQt1Rs=;
	b=TIlVU7jXflBGbSaJ5iDmIY1b3L/Uvqjh376KpCMEU7/8V8wi+XTlTzKjQ3KPAw0HSe2W
	 cJQVCfEkO03f79Csc/yKcDpJ65ho81jVkyOzAZko0M6NlooODDfiwuXK1Kmpe/jzm4uSL
	 MNAjFzbtLreRQ+oGqEFjmuPdtqrz5uhmzMG7m9UObCSWYFRHh/O1JxRUBmFpKml7OKfho
	 uo7lnse/SYduDJ3H8ZSdugV5WXY27s80Si3gV59337k7kTc0L89I6rmzu/A2rBGzocfQJ
	 vhYlCrfWm8jQJ4K9NkiwA5GIVP04gMY6p68Pm7DTvcSWxceMJTIgcHKrUdbMgUVwr6w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796745221;
	bh=D0lUF4mZfU52gJb8cd5k4t044dWbUvdyGtXntFQt1Rs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p6rNHvKX2DdUoNPWZuKnydVwXmCAeBXNQISRYybs4lObSmZ3IcKt4Cch6TKCuKZvH
	 fQZ3nzyPY01wgvTPDoII3lH7VvZDQAOuscX7AdwAXCfMw+hr0iWTgv/979/x5UnVl8
	 bR652r7nXC2UqZhBp0lmsiDNPKxodVm/4HvHbwoedY2tmSep0QVAKhX1CwAV4wlS/M
	 2IXJ5WehpRZeJse1WHMQCfhMQ0gcf8utD7u7Yy9bSORpe0fQVS95d0doR07W/o8qKe
	 +5kjQgFn0cGm4AsH7ayseHljQJ7V14nRjb/NXNRobW8DXEAvl2XoOC7jklyG4WDrkK
	 7xqjfgXnBBMIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EC3E860ACC;
	Tue,  8 Dec 2026 15:53:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 54E7B317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 46EA3405CC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id faJRO6w6FW3c for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 64FA6405AE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=XC7u1pGk
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 64FA6405AE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:32 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so45817625e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796745211; x=1797350011;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D0lUF4mZfU52gJb8cd5k4t044dWbUvdyGtXntFQt1Rs=;
 b=XC7u1pGkrU4rXcFBpHtZbNlED3sNZNjSqAvVMemC77hUP5+sduI5u/Izhl/SFE/RLq
 U+8KTJT6YgW9Ser4FRTDloDIeRcVrlnP2AAjhS22L5ik43+VW64SuAbSkGoeMTbALuub
 aceC/ltY8F5bdIzj9XOg8JMhMORWdq0YYhAoR07/CCc6O6v/t7Nh99YbDNAU4ebFO6qJ
 3FFbpsdAvBuc1CV8fMFLODj5bAEHmQmWqGVEzZDEyQm1uL3BZdoutob9RlZeocL2rwFt
 UrIwhSA7L9sVu4NGZE1/L0UOLw8fdMdUtnYzX0rlbqRQH6Y0VqVmwojwzqAl/rlf0WQy
 WTGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745211; x=1797350011;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=D0lUF4mZfU52gJb8cd5k4t044dWbUvdyGtXntFQt1Rs=;
 b=WTFH10AGp9R5DRj5Mlvb+UbvhkVj1PmUepjT1Y8hMgn7THZ49Q28baOfoE4F9kJU7F
 xu4abLAPtzoxoAtTi3gPjbPLqwQkiv0pKrFbnfkkq7yjVyphbyZFTSzdw1uWsg+v1BHX
 V0k4IBmA/iGQiloVMAgmenj2e58oVyot7Hby/Vn23oJTUmcNwEqtOSs4GZePdxkDjIUW
 9+SKU9UqK9FDZ62hUEnYCB3j9Yjg3tjbrubmJ1LLbZipDL2agI1wO2Lm1y+VqjC+zzCC
 guEwTojFkHCixGOvJ7QzbU4/+fWFqCJYjnd+bgOuqXTzaALygJJvpGm0Uc6vNP09nNUQ
 rGeg==
X-Gm-Message-State: APuU4Z+3Y/SjEVawuhda7Xe04rywHcJeUKT7wXEqk3KdpJbuYOuT8SF4
 mP9ioiPORHWw+zQcaKHY6TZY21pOgGngjBdNdIvi25i8wLQS9NbSrfwhYcC6vtmn7Jonytj+sZQ
 +LqOGXV4=
X-Gm-Gg: AZFdTZfYqxj+dvJbY4imaKNsYF8Cc2M7muk2NjiH1n0erV44xnHmC32vOThfI3mgpDh
 ahy6fQTC8Kph+l7iWf8hUKVw81OUdlOXOo/XW83IfLdNmYB4rFUvu6IW7TA4PcqIS9wN9uuPhwT
 zOoNdNmpSpfI8NEvAa1hHTGtV6qH9hLR5s6Hi0JHii5mCzK3wWrbtyciWmRfx3SMIah2uqTnBPC
 oRTjo287iq/WWplAKmnjvhcN1D8i1fVRlQkN7V4wdS0Me4hfgm1dSPGcG7TDJBURj7sPqZmvlsU
 E+FFQ69TXyTVkKwlRODypGfdlSVFhzfJxHhuvxcIKeUO4ahKtt/eUryKhzY7HLFPf0fi+X7uLBf
 0J51eUdPAExajIL+JXO+d0RWhutx2stffozYzLLdRjO13KAYYJvf1zD8qWCQTIG9EfZ/keMWvzQ
 W6Eef0iHAvhvSIcavYTK1XeVo2hPImeuEruuLLnoV29yvh+qcPsgKjx/TnpMCsWNXpwIczhtZ/K
 Rwocwe9rBHuWxcucktkqWJh1jqleqHtHF6mToSlel0R7FwYnrmfLFECu9+r22vMDVncGS025NMH
 70PrdOJNrHWFmPU1WZwo6AvqTcnrhBA3q0tsw4riK2Dk7ebsAEN7c+J6KiPEqUutp5lMrvDugZm
 CgIieAxrg1W09oGXp+6uC4yvdYDBD/ThgNghE0Ksv1BPeYdtaFNpMDX4WF9SbzAqIpKFyOTvSIc
 u677cRTzkFeyE=
X-Received: by 2002:a05:600c:6285:b0:4a2:1a:a116 with SMTP id
 5b1f17b1804b1-4bbeb60138fmr279893535e9.0.1796745211133; 
 Tue, 08 Dec 2026 07:53:31 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07f60385sm107107255e9.4.2026.12.08.07.53.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:53:30 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 08 Dec 2026 16:53:57 +0100
Subject: [PATCH 3/7] doc: pdfdocs: instruct LaTeX to cope with deeper nesting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-doc-building-v1-3-4e3a406b9748@baylibre.com>
References: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
In-Reply-To: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some pages nest lists deeper than LaTeX supports by default, making
pdfdocs fail with:

  ! LaTeX Error: Too deeply nested.

Increase the "maxlistdepth" parameter so LaTeX deals with the deeper
nesting.

Based on Linux commit 0df8669f69a8 ("docs: Instruct LaTeX to cope with
deeper nesting").

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/conf.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/conf.py b/doc/conf.py
index 0d56e4f7c3c..c634e83b815 100644
--- a/doc/conf.py
+++ b/doc/conf.py
@@ -360,6 +360,10 @@ latex_elements = {
     # Latex figure (float) alignment
     #'figure_align': 'htbp',
 
+    # Some of our authors are fond of deep nesting; tell latex to
+    # cope.
+    'maxlistdepth': '10',
+
     # Don't mangle with UTF-8 chars
     'inputenc': '',
     'utf8extra': '',

-- 
2.56.1

