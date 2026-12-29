Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D354606A697
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FsG7bdJ1;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=K4NILRC5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1324480D6E;
	Tue, 29 Dec 2026 17:27:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A0pijNKyMjmG; Tue, 29 Dec 2026 17:27:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C0E7480B00
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565240;
	b=AytCcs3ufwFcuzLrKaDvqKcTWS+tWPggcEjR92jf5eV57TLvvdoT9c7LPy2jiWbY4Oxh
	 BPM5+2AEvo0K3eQsXlIGefj05bdh/szjM93S8PUW5W8iVq9VLMtlereWD6aaIjSQhqEFU
	 7e4rkW3QJYDseaWMvCo+EXpUY/+KtRLL0iismLl2AT7uiCKcoJ+A8YevMVrjZenPkLfrj
	 1YY3h+B6aO1C0sp7LIStPFvl/wMqtOla+9+HwuDrXTe0TMHELpqSTyaGXAF5gF/JSAHBu
	 465I3lrGdNcStVd1nGB12VFwWbUjVwLuGueBzfhgBJLOZlL/+b4Gn4X/ZwI6svOrg4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565240;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mWjaC1doCdM3Iq+0M0ohlRQ1jnv937ZC4hLavF8zWvg=;
	b=Dq3LgqfLl4sBM+czgDz+iYy99jvUo5uWxHEfdeuONSYouLoso+Drt0M+W4mL7R7VeU0Y
	 nT7nlyF6v3pgHqkErtVWaLPTPD14OMSyoStbnebpHq6QyULUsU94aYO08U9ihpAbsNH7W
	 ihvik8oaEgsFZYCBb6IvmWLzAXEUua4HwSjCOCMIeolYHxDzofGeB3UHhCaBMAq7VOH82
	 54gdhtvn+uApxeV64FIVhXMTlEo/L0d5gm15CyO8+Y+5IRMwwOTW7wDku2TQw19rEuXQ8
	 HXZ9ClD5XvemveCklndE+f6lU3/TrtsnzBrz3oZ+JzPJ/FfrkvULA3uactvGysNhLOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565240;
	bh=mWjaC1doCdM3Iq+0M0ohlRQ1jnv937ZC4hLavF8zWvg=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FsG7bdJ1YPEmFMJ6ml3fNPAp/O0JhaB9BxXGQwckh0dxFe1EnwVK0G7GiimLSfRFf
	 XzEQyDhUaXGLeIBrFrEr6Cp2CKN3Y/P59JWcsuRSffZOBP64EmSxNUY4rOa/+Jd7Tm
	 yJb6+sjzp0vMg8Ob8iwoPrL61/N1D+4FZT+6SJHsLlg+YTX5ywuI3BzTyR3SOoNqXS
	 sDCwG0B6N5BL8yIUcHK8h+P4ijKEhCLkqEOEJX5Rwt45khIBcrIlxQa3JcCKTwZeVX
	 mwGLzEUZjclCLo17IAhfozGCP1oqCp0k4yNYWomtLuNFO2iKYvVd6rUYF7IpZO7L34
	 o/vCYz5+Z/hlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C0E7480B00;
	Tue, 29 Dec 2026 17:27:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 50B512A8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 42901607FE
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q8mzThFDb2ff for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EECB4607D8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=K4NILRC5
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EECB4607D8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:11 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so4045977f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798565229; x=1799170029;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mWjaC1doCdM3Iq+0M0ohlRQ1jnv937ZC4hLavF8zWvg=;
 b=K4NILRC5JHv+WQkSm1Rpbm7ASfQ4FUM+F+9ZmzDqxpb7C67owWGpfF7RwwrjbE0GAZ
 qM+Qsx8WK8O6X7czfP1J2OIZOByaOtp30sLO4hK0z96kcSqIWsI7eNOgeeWdl3S8G5ub
 YckvWg+INSoM1DzxzxobM7PKFrbFCszJNOa77M33yBJF5x7t2w09efUn411xIpY9Gnh5
 ZHSnytS/KBK0KOwj194XWhkosFjSl0TBYNZbKl0+gSkaSOYPYUsjqyF3eY2tWKpSCyK1
 QEb9fBLe/Hr88k4h9Jgri3+QdZYFEOZ+WA7hQw7eR1yeKM88uxTouQWD8CCFz1pbJqxE
 WUpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565229; x=1799170029;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mWjaC1doCdM3Iq+0M0ohlRQ1jnv937ZC4hLavF8zWvg=;
 b=XT03CO1xtEVda4JHajwbWFfqbfNsQ5a+/zsewSt/DOEzpNl1db/4oR5ep8rCLHfYWq
 I7a56p0uXuI04dJnaW2xDpk/18f/6lLI7s/g+r8xNeI+Taq8UbXijG8sPECl9JBMYJJ5
 5aRkI075lpWwDAoZFgs562VAgZYesX3OePMY/OqmSTs1PXDdj1kDiYNMB9uG/qdnrLK9
 WD9LA15zwJa9cr/McaXAN6E7VJwsrOxgUXNvi5xwtVHLbuwvgdf8WdGf1AhEK2ryCvI3
 0heBPeMqlKeW2rs6n+kY2u5k+PCGzGR8IgBE+O9VOPZ+jbLz3hnoxdalPobioSSBV2Pf
 0N8Q==
X-Gm-Message-State: AB4q+uHo1NNu/7qNur+/H7CZ029kVQl0LqX6UqDoBtiO1PGXb4tSEPfU
 MRq/2MfCf7iYM0jfXtPkfhIDuuryIf9KptJNblRR4f2nNGyp50iFBGQss2bs+ESKANZhPBMlVt2
 8ht55ELQ=
X-Gm-Gg: AZFdTZdJyNhuOBimoapYTiFKoCMxyMukjY61jesRCzBdJQbWTmw/hX8d4ZQVSmkbyOS
 ZygVkyRKyeN/SVAUyokLww/E1qZerGhF4AviTO2Z4ASmuu74RD6M11I8QYHHIjlowhtVeF00RNf
 RUWLREeieURfX9cTkadDxXd+L9qruAkt6/UjasmW3l7DlhIROzuA8wmWiNWQPmpRH1qA3/iJC+E
 AkTGL27RxMZqBKf7ZvNmL36/zgIqIDu9f6OGRdfw3knD2DOZWk/z91ix3mLkAGiBXupIgmNff68
 CL8KUyM70I0wEKeDkGWrjhZ57uIO5kg67+hghpL861+AmE+2WFPVsQwSZgcBsZjLtVkpY+h8yyy
 HxBI28ZOs6Nm8mxCbNw7J3j320lQuLizF8V5GbYEiec6jeGgx7tKInrNVoPLyqs9ZLcbV0xflw8
 cXxURpBIdYc5t32g1vYcoRQ8eHxZtiAkDbHgHercv5yXnj+UQM3U+P1wtawzbuBchyeFTyWGY5t
 9WMYnFmG8RjH264hsYJrLvlf20NkQ8F2LZRc0xg2fsDOpdijrYbkA0U27Fp/wodaEhhyYy+ul94
 H8vzgEd+RBZiKMV+lbU3Nrevhky8RWPGWCJAlz9rwu7UZcKQYVEApGQMj4Hw+bR1ZyQFYiyNAxn
 IKlW0PwZULTofuxR/gMJWASCfkeG8MfXfh7nAlUtPr6nC8Zp2u0rU3lRzzYLM2Kci9Lw2BmSKg4
 UKRguPrsQHFh6A9bC9SM6p41dUMenWwu0=
X-Received: by 2002:a05:6000:41da:b0:4f1:4982:ac9f with SMTP id
 ffacd0b85a97d-4f14982ad41mr27272364f8f.10.1798565229374; 
 Tue, 29 Dec 2026 09:27:09 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm49439264f8f.33.2026.12.29.09.27.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:27:09 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Subject: [PATCH v2 0/2] Fix cmd: clk: Print error codes from clk_get_rate()
 as signed in "clk dump"
Date: Tue, 29 Dec 2026 18:27:46 +0100
Message-Id: <20261229-clk-dump-display-error-v2-0-45f9c33a416a@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0K6dgwtpqgr7mFY0HYqo0DJFIiEc
 HcBD+DyJe+/v4iITBjFPVkE40SRQreBOiXC1lX3RCC3sVCp0lJJDbZ5gxvbHhzFvqlmQObAcNM
 etbdZrlQmtnHP6OlzhB/lj+NoXmiHvbYbNcUh8Hw8T3L3/p5MElIwV9TOp5irS16Yam7IMJ5ta
 EW5rusXcD4Az9EAAAA=
X-Change-ID: 20261216-clk-dump-display-error-96fe6fc37223
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Qasim Ijaz <Qasim.Ijaz@analog.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798565267; l=1613;
 i=jstephan@baylibre.com; h=from:subject:message-id;
 bh=pGWJEJRwCYfdYMy1jq37RMkBCbVeLLj3kV6RET931nQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgphAWFBQbyQxHwqbCvwEwIl9NQxnNa
 Ewt+3w/AUXP10QAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QCTNN4TKadBY/4UlPNKrYxvVsJ5fWGmumycPRzorQc6GsCwQGD9UiENMk71AIvYupezoV38z9NM
 ZXwit/szGSww=
X-Developer-Key: i=jstephan@baylibre.com; a=openssh;
 fpr=SHA256:PPc8djUi3lnQXuiRHH4CZ/icbEYOsksrEsOV7pDEmZg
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

clk_get_rate() returns either a rate in Hz or a negative error code
encoded in an ulong. "clk dump" prints the value with %lu, so an error
shows up as a huge bogus rate.

I found this issue on a k3 pico itx when running clock dump :

  18446744073709551597         0        |-- espi_sclk

Use IS_ERR_VALUE() to detect errors and print 0 instead:

  0                  0        |-- espi_sclk

The issue is now fixed on next, as a side effect, by 87cac3169a07 ("clk:
spacemit: k3: use dummy clock to solve parent lookup") which just landed
yesterday. But I do believe this print issue should be fixed.

Add a preparatory patch to sort headers first

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
Changes in v2:
- in case of error, display 0 instead of the error code, as suggested by
  Nuno
- reword commit message to describe the generic orphan clock case
  instead of the K3 specific example
- Link to v1: https://patch.msgid.link/20261216-clk-dump-display-error-v1-0-b8e6df0e7247@baylibre.com

To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
Cc: Julien Stephan <jstephan@baylibre.com>
Cc: Qasim Ijaz <Qasim.Ijaz@analog.com>
Cc: Nuno Sá <nuno.sa@analog.com>

---
Julien Stephan (2):
      cmd: clk: Sort header includes
      cmd: clk: Print 0 for clk_get_rate() errors in "clk dump"

 cmd/clk.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)
---
base-commit: 6989781c876f1ed2d72609d1eb5cc62677dc5a2a
change-id: 20261216-clk-dump-display-error-96fe6fc37223

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

