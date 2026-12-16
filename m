Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F03606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bppgasaG;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Vh2ynS+3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B4A582198;
	Wed, 16 Dec 2026 14:41:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Iugwuphx9Zen; Wed, 16 Dec 2026 14:41:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 414298215B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432065;
	b=i7EknzUCJimxjSXwB1uWZGy1A+EQ4rpk2ATil+4nnNgK9pfUXVP7owPaj6aOJuak2Prs
	 Mk5g1Xqm1Esb9Gr3k0xwGa9RTe5DrhJl9EpBhZFmtqTCYuD99QzE2BtSgRJ2mfMn1oWBX
	 xLgRwuRpcMpws/Jte0IQztIilkNJSi3+DUmg+rpOJkl2aNMB/xV5foST5oS1uKl3Q5gcd
	 PL0Dn8NCqeCEnReN/dVQRRbbFejkcWRXf22bruJZojUjfne9j5k5Wo+FOsUyNNSvT4Ce2
	 Cv0Amvz843za5VIgq+gj5xxg/u2Np0NHXaou03eec1XeC9H2+71Rlb1GzVJj3WCS0Xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432065;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=CHzrlzB/mjQDDZEpfTVcHerMObgEkUGQS8ZAvQOvHoM=;
	b=taJjDkcAK557fI5t9Hg8YJQTaujtRBmTKW9+zi9k5YOEBHz1UJ8A/E4EuwbP6eMQPxF2
	 oYg2fl5FZAnV0Iygw1UQCwvkOUVe0FWmFBdar4mu2WrxKOXHo2GJ//SLRIKg6GBJ4MndR
	 fZ/lNBl5IhUoSNn/QJI861l8Dl2Nxg6L1toIkzcQhUsyQ/TDEhIBob6tGBdKx/AhHAxqU
	 Xy/wICcuSM4CjN5I76Wolowr60TUXgenlPOX7FCxgEomrjuM8gM8W/uoFvY6glHoUCVKo
	 HhmAlwDZRsExT3obcoJGCe2S94ZF+mZ9EpWbqL7Q5+Ui+y2SJEDlnvcxc5YUCb8GOcA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Vh2ynS+3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432065;
	bh=CHzrlzB/mjQDDZEpfTVcHerMObgEkUGQS8ZAvQOvHoM=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bppgasaGsfrxJKKNAaA43N1iObehHlG7tLVZur0k7Zh8SDAk+uuyI5eOZpJKe1GQx
	 RQm1gFhQOZagXkEgxC1+XCgD5ign7KXmgdVWGqEKa6ETD1SCN/2HgqAn4c2oP0eSTX
	 OlSVEunKu8VsyL733irzKr2LftZdMaYkqa6Wb8CwQ1JyUQGEVr5jD90hcwYlUUCbmJ
	 c9euSLE3WjjFqdjiODdHO1wortt+SI4RXgOjJTErv2FPsTnuP7htZ5yq5fzmVdXbCj
	 gEWvaTTmRTmMrURJ5LFDKovIvjGOSwZsgMD7V6BOadZNBqDhvWrpCUnv4986x+UMAe
	 w6XdHMbSTWSYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 414298215B;
	Wed, 16 Dec 2026 14:41:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D56A762
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:41:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3E62B8213E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:41:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SyZP1IL6qy09 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:41:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3DA8D820B9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Vh2ynS+3
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3DA8D820B9
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:41:00 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4ea2128ddc9so810038f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 06:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797432058; x=1798036858;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CHzrlzB/mjQDDZEpfTVcHerMObgEkUGQS8ZAvQOvHoM=;
 b=Vh2ynS+3BLd3Ijv/AtY3GET0BGq/LGDKt39+d2LPG+/DcIfUx8WWsEdUtb9/zqblon
 fZdqs3/rlTLG9uo1bkXRXSRs+m3+RifceSF/JO0lBIXzQjLKmDAgcPVJz524Og7Blmtt
 q21A4w3/08+uRED/C45HOnoA6bj7ZBi9NwA07K7GznmWoly0bzgbSl80MnsXQjPQmM13
 uppVLtFLU7RwoKlVekaUfJjiKe6s3CWbEDgI2ceYl0JDOSfx8YhzGlf/ElFDBW+nQ7kh
 r2CPP29yapOnIahRPMnwIQnLZ1dKqpPUx9zZ0zbP7k2huA3C7jX8wEd7N7Wm04h1eFnp
 r2Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797432058; x=1798036858;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CHzrlzB/mjQDDZEpfTVcHerMObgEkUGQS8ZAvQOvHoM=;
 b=a1vLMqkZOV446oPO85GcWoShA0Dim/Pem2pxOZeDbcAqy+aW3cnO46oX28JBra7/1d
 AEBQ+nlx9JT8HyvJK3Xi+VrhNrqApDOeG3+HuX4OlbJrVVyG7Kq9XC+/NJn1VOiO6rob
 tjTQqnbvH1t+5RBKTfgTTQlYSBiGDLRccdOwGPibF+GWIdpgnlcm2klReIIgSuoapgX0
 +pDrbaO2q193sBGqkzPIjJ692WmNXsHMTNTU9Hkuw489hv4rd+q/FizgwG70rFUXPq4r
 rxDFHoe9JEUZba/hER6eS7xRzga8Qv+cGeQkEh/jndumwkBXLY98Nm3NhuVOTF/7787R
 1vFg==
X-Gm-Message-State: AB4q+uE+A01aGwWaXhqs0ysiSXqW1D+tDK4r/t/G0Dc0mVhjZRN/fHeX
 dJxc0vOn4px7X5Kv+1dXuzx8kz1KhZTjM0O7qxUlxqSWJvPihflcQh32aUrK61WF9ug=
X-Gm-Gg: AZFdTZe+WqA1hGYU2EANLWy93CXKHAQ8l9Ks5Zr7y/kuALRcch8IfhCexRzn0Iwr8Ln
 Qy1AgddftFPa5zDno5kpqsw7CJlQmfFnFydFZyRvwAku4FNqHY/MXLxG7go8Kyim2Chu7AfAERn
 DsIn5y8xh1vR9/DKhOb0vfGrJ/zwvNSIcdcsYdUiG+DcUcKl2dbvSGqEEIiDW11UpXlC1w6LcTc
 u1/kWbzNZDA5r2S+iJMkajxL2pM7ka6eO9CIl3zdvlbc+t+vlZ2vG8H8JozQJO/ttknMaj/ujn9
 6U5bRrwdaI4Gzr6lDEtaKyLsn291K3Y8hAZH+sO7DP9kpxLPvdBxXjypabVfWxtYc1+S2TauFj/
 h/Td7RryAs5jfQ+MflWGIFD2c0m+WSnw0yxNUmGlIgbE9/zNOXuyzWDuEVvS1302H+eLTOg7Xbd
 GdkIJlYKTfCiXg6JgwkbY2UKQq5hwKoLNVUHtRe54VZKrYncX+0LuJAcgc55EwaqVNClw48/pnS
 FNJSrqz0VZllbz9AuYjonn1YwxTP2NABDTnnkwAWTcyMKOOKk/FMfffXfP4s4YmFAixGZyXH56l
 63HHye1t2/56C2ZqfUhgz0g+bSB9CWf4V1fz1OBWykCtdQI5m8QbCIh0nuNKAGmQyaGY5SkZaPE
 BIxtTvQUgrk9vg/ORLbDKgnB5I7Q0zztz2CU9GwJVb0K6uBHA6CXLT5Ru5c/kSCWMRw==
X-Received: by 2002:a05:6000:1445:b0:4a6:5a2a:f5a3 with SMTP id
 ffacd0b85a97d-4ea7ad5e69amr4611623f8f.3.1797432058340; 
 Wed, 16 Dec 2026 06:40:58 -0800 (PST)
Received: from [10.1.5.176] (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb7a0f44a1sm571994f8f.16.2026.12.16.06.40.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:40:57 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Subject: [PATCH 0/2] Fix cmd: clk: Print error codes from clk_get_rate() as
 signed in "clk dump"
Date: Wed, 16 Dec 2026 15:41:28 +0100
Message-Id: <20261216-clk-dump-display-error-v1-0-b8e6df0e7247@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAyA4VchPduElWREX8V4wK3TIsLSgtEQ3
 t0px+/w/ysYq7DBqVpB+SUm01jgDhWEezfeGCUWA9XkHTmPYXhgXJ4Zo1geug+y6qR49Il9Ck1
 L1ECJs3KS9398vuy25dpzmH832LYvsPonCnoAAAA=
X-Change-ID: 20261216-clk-dump-display-error-96fe6fc37223
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Qasim Ijaz <Qasim.Ijaz@analog.com>, Julien Stephan <jstephan@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clk_get_rate() returns either a rate in Hz or a negative error code
encoded in an ulong. "clk dump" prints the value with %lu, so an error
shows up as a huge bogus rate.

I found this issue on a k3 pico itx when running clock dump :

  18446744073709551597         0        |-- espi_sclk

Use IS_ERR_VALUE() to detect errors and print them as signed integers
instead:

  -19                  0        |-- espi_sclk

The issue is now fixed on next, as a side effect, by 87cac3169a07 ("clk:
spacemit: k3: use dummy clock to solve parent lookup") which just landed
yesterday. But I do believe this print issue should be fixed.

Add a preparatory patch to sort headers first

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
Julien Stephan (2):
      cmd: clk: Sort header includes
      cmd: clk: Print error codes from clk_get_rate() as signed in "clk dump"

 cmd/clk.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)
---
base-commit: 6851b31c76c8ba6ff148f59bf53ce1642ef95987
change-id: 20261216-clk-dump-display-error-96fe6fc37223

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

