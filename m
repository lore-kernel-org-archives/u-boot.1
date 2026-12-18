Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3492606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=abEfqEoh;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=G5oKf3i9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA79382159;
	Fri, 18 Dec 2026 09:49:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qocFZYeuVCc1; Fri, 18 Dec 2026 09:49:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BFD9681EA5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587348;
	b=qBd/Eipo+VQ/K1FSKFvy6mc4wp/l5wxRxb/wOU2drClgBvlyYdc2zSmuw4QUE7KEBnDQ
	 +lsXd313GcttxOG8FYWwnNhmRAF5gBdFw4usvgALKFujVwI1fyFCrdD3nnZsYegnC3twh
	 EvMJoq9nA0qU5Os0vpsZhLkqe1snAJ9zoVbfYPnz2/crda9aNCCOneVHP+AqmPUL7EkRg
	 3VCFkR6Gx4mUahwRnwla9cYubVDAoQFJX4l4e7D9lzJ/cX6EvLkgIeFN3SbRMSze+noOi
	 P/K2NJ3Ey6nXOb/f4gnLCw1mKwZnRDolBuiYFGeTi3XZ7ulAbtA78S08pAYeCY0wB6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587348;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=utrBgG+pVBn2n5eU8/qDo/LBAH6rUg2HicnNWDUPGkc=;
	b=WJ8TnuTm+lKBABALIgkPMIGnlfOh04EL+yvcfKIfNwRUFShDgkG3xPk17QgluXWKKlyf
	 mueEvpSHCEnKW+TD9v3k0bhzDHup/dDBheGSDmslasiSVxJVLtK3TKCYxI/468MMJ9YJ+
	 e9xpxap2EM4V3Y23XFN9aZ+Hkhf4nBG0gVR1/st+6d/i0PSefXtDp9WmcWFdxkcPSPgky
	 2Tg7ylJcpfFqHdxT5JYbooUOZ09/1IQ8N05Jpx6hgBpSEfRdoBzLrE/RblNlg+yEtAvoC
	 EV84A/bBqN3o90xgS9ZsRqS6vSZErjiQf7ddgdpId23+w1Rx65Ssze6/T/y//wMXdlQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587348;
	bh=utrBgG+pVBn2n5eU8/qDo/LBAH6rUg2HicnNWDUPGkc=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=abEfqEoh2V6AYK15RPbs7NR6AUSgTA8u6caPlLne2U6O/0SxS33MMPwL1zWfMbt0t
	 nJJgXjDVnNo6nLBOL+X8CZ+iASH845iKnjadmGzNWdbleTAkPVLzsMQH+D8defY9sp
	 b6DBzrNgW8FIToB7KNGmehOCCX4BxgJT/pnXZvh+0zcqLEfRLPlEp8zm5ZcYz9KhF6
	 tOB6NsVzRpQJyZl2kE4UDDT0pUd+mV6sa/csEUHKhMfi21/aF23TUzKje2189M47jd
	 dca73X3jLArdiJCTmIz42BtZYwCJY9ijbe3rCmzpCDABvLpOdBRfXh+octjO/oHIVy
	 yZZlFQFoYo2XA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFD9681EA5;
	Fri, 18 Dec 2026 09:49:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 538AD25C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:49:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4535C40B1C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:49:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mcJYP3cQX9Ld for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:49:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 26A2740052
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=G5oKf3i9
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 26A2740052
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:49:03 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso1308859f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587342; x=1798192142;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=utrBgG+pVBn2n5eU8/qDo/LBAH6rUg2HicnNWDUPGkc=;
 b=G5oKf3i9VMhavACOA0DtXvVbNMMkh3Gtb54o5aoeJrHKdj+EK7OPMrXrBFoAPP3Q4k
 Qh3fkuNpk4ZBzsUrA8F66YO6vGyAoWQjCODM/tvCHCGxm2jJFvao5QjOa1mwUTzeyvRi
 stCzW2e1sCLxnDuPySvmbPEVtOp64jL/UfbIofkrZ/8AN4N54sHntyBhjCHZ8lOwA0bT
 ZpdIDKmSeMCFNdJAWLYXsICZNxY/mkDdk2MY3JdQb7QKEcEXJbze0u3J8j5Hf8eBOwJu
 RI3kSBA9tlee8mUDefrAj9Sy6toRAid1/Gb3VtU6PnCehH7fmPdnKIlh/gclee/e2Cjg
 WzmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587342; x=1798192142;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=utrBgG+pVBn2n5eU8/qDo/LBAH6rUg2HicnNWDUPGkc=;
 b=jjtwFzBo0Ek5F3YCE/fGf7PC2GP35KSJ/NI8kpqLh0w8fIhyFV/nneBtiYctN6awri
 EIygBdRTu3CrG6G/0f7xLKLYH8VwX54NCH6FBUY1OoUtjiGa+KgJorDE0bUg67yTfPF+
 VLsnCMo/B1BO2WT+uHkrUYnoLCX4YvwakJPyIILMO9O2qzbJFOL7+++nbq3ao4VYzlC7
 vCGVPfpxMB4J8Bv6+a2oHIh3AlOkgdkYn3sLBYmCgk5hhGVKijIegxQHlq9Ab0BdSCmS
 q1x63sihn2XI4r+5mfCEfJp29nI5Mh8b+b5VOrvT67u//d6OWUwm8obXrn98KTEi80zD
 MVGA==
X-Gm-Message-State: AB4q+uF57Fbwne7An8Egql403YDnLhMJW4xpwOZyoEDMagoKfVmQXNgg
 pzWvT3ckuP55TH6Y+rk5G6ukLHETC5T+xDd2kYZiRBhJH8S6alkee2wgtqCILtVVbK0=
X-Gm-Gg: AZFdTZdxtBOHwPN6YEJE7Uz/L2KEQHa0dF0oOkCYK6tJbQOG+CJGQQdG5MBpWEAaFda
 D7qIezoxXz5a9wQ1CrQKR8DZRUUlEg2WPYh4IT+KKPJEaWWN3pg/FaTggoCdOmb2bDla/HMoOd5
 tmTK7S6t3kT50IcNlkxlHYDA8iWvRdSvkL8iO8huMOsx+G//beOL9P8crxUABJBdQOUxWPuAl9H
 gZXclV9afaNCccRO121KWse5xBJsnU0O92FYH8FdZ8tMqybD4jj6/IhqJV2FuaQg7dBGxkTC60T
 U2CW05/k6NVYWh1AMk3wJqKYOK79zzT4zld+KAAD9JVX+UvCUaj/DfCM6i/a/38qLKjvEEIVmnu
 U8BN12E4T/baYpOT0uR7v4XQZ91GguLt/eVK7jgiyhHIrH3MyZxmPxzxczPJZl3yEbpOdfJW2pS
 y8XB9/dqmBOmkyFMNAfuICRmqm0rFRL8ECgZuxhTSdOkuaC3QyUI1aK9Iblt1ky5a6b1MLtQgBG
 qPzdSJWwtTnZBeSyp3ul3coXq/A/Z3M4MuOV0oosDJUfPAMO9lMXC3HzV3QHbHpfk5sl3FKUKtY
 P3oohU4UABnAdVUuE9jg3VKTihqfKUvjujcys/dtEi6Fq8lAA5gNUXbZu6IjaPEz8zdjQMq8/Tp
 crw==
X-Received: by 2002:a05:6000:186b:b0:4ed:d109:55b7 with SMTP id
 ffacd0b85a97d-4edd109595amr1431036f8f.7.1797587341712; 
 Fri, 18 Dec 2026 01:49:01 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecab643c23sm7301881f8f.12.2026.12.18.01.49.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:49:01 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:48:59 +0100
Subject: [PATCH v4] arm: renesas: Enable env erase command on all R-Car systems
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-rcar-env-erase-config-v4-1-28cab1d7ca73@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAIoBJWsC/yXNywrCMBBG4Vcps3bA1FIvryIu4vhPHJFEJlqE0
 nc36vLbnDNThRsqHbqZHJNVK7lhWHUk15gT2C7N1K/7MfRhx3JHKqom7BKdkSeGxwqWktUS6z7
 IVkcMUTbUKg+H2vt3OJ7+rq/zDfL8ZmlZPgdKyZiDAAAA
X-Change-ID: 20261218-clegoffic-rcar-env-erase-config-f91c7f6e4ac3
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
X-Mailer: b4 0.17-dev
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

Enable the "env erase" command on all R-Car systems. It erases the saved
environment, so the next boot starts with the default environment.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
On the R-Car boards that keep their environment in flash, env erase also
needs the series "env: flash: Add env erase". Until then, it prints "not
possible" there.

Tested on the Ironhide board.
An LLM was used to review the patch.
---
Changes in v4:
- Split from the env erase series v3 as Marek asked
- Link to v3: https://patch.msgid.link/20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com

Changes in v3:
- Rebase on next for commit 45bbf7f9cc19 ("arm64: renesas: Disable SPI NOR
  on Renesas R-Car Gen3 Salvator-X(S) and ULCB"). Without it, env erase
  makes the Salvator-X(S) u-boot.img exceed its size limit.
  CI on v2: https://dev.azure.com/u-boot/u-boot/_build/results?buildId=13811
  CI on v3: https://dev.azure.com/u-boot/u-boot/_build/results?buildId=13849
- Link to v2: https://patch.msgid.link/20261125-clegoffic-env-flash-erase-v2-0-8d31a33a54d2@baylibre.com

Changes in v2:
- Enable CMD_ERASEENV once for all R-Car boards in renesas_rcar.config
  instead of in each Ironhide defconfig
- Link to v1: https://patch.msgid.link/20261026-clegoffic-env-flash-erase-v1-0-18777abd1bde@baylibre.com
---
 configs/renesas_rcar.config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/renesas_rcar.config b/configs/renesas_rcar.config
index fb9c23046567..eacf0dfa612f 100644
--- a/configs/renesas_rcar.config
+++ b/configs/renesas_rcar.config
@@ -2,6 +2,7 @@ CONFIG_CLK=y
 CONFIG_CLK_RENESAS=y
 CONFIG_CMD_BOOTZ=y
 CONFIG_CMD_DHCP=y
+CONFIG_CMD_ERASEENV=y
 CONFIG_CMD_EXT2=y
 CONFIG_CMD_EXT4=y
 CONFIG_CMD_EXT4_WRITE=y

---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261218-clegoffic-rcar-env-erase-config-f91c7f6e4ac3

Best regards,
--  
Clément Le Goffic <clegoffic@baylibre.com>

