Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25113606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 19:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v8yXDpqd;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZxuUT/o8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E89AE6088F;
	Mon, 14 Dec 2026 19:48:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VuN9Aa-KORBQ; Mon, 14 Dec 2026 19:48:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B6592606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797277728;
	b=Pti+GHlH1XMze2Rvp50xSuRFdCnJV9uVQWl3qPccqE1YHg7s8eRMtZQMqWN37xXI3rHo
	 D5I2z75K64gV0kjFa60kiDlZ4M2Z2bBhnM75+gHkAOe7QKfnv0FaoeemW5KjHqOgvPqQK
	 eC7Or8G/gw64kGnsw9GAhk/WrL4APu2GMe+HHqX69ct9ecYDZLQfn+2bM2z7C5ycGszaj
	 VzIxcA/cIfG+EhSMpPQJWSRLl8FDy2Qz3pv/fz/9JwNHtUpWfCb2inr3vHPpAq3Xs0CSp
	 jiBaGjf/FkScb/Q+KoyMiGQFw8kPX2m9dUUoNw88A3JTfrKY4dp/n0ZKPv7D/TgjXzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797277728;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bNVXc5lqnlfGcjl6ekKAX4Ka0N1ERDrCUjEGAzcCuYE=;
	b=RqLJ29XHLx/VjQscBk7aXf3cJo1vWzXwQGABGZKwsrBRTYPUN5PVeOsOlhJwIwmKZq1g
	 FkzZQQblrPZ2ThClQzHiqjU364pYbCYJYh+HCKWCgcH86y8xP3YtIkf/ppKuisl+XA7Eh
	 vNTv8RBQXNrY7JtRgPnSbvUVA2JYvMZZ2lTOKOoo0UAX1w2/NplM6dBQn+2J3wEKWmzzB
	 B+6ilAwfKx2o14vUopXVRZ6YOfm3BgbcKmrhpPbaMUkM4yQXD/AUWtIAUtSrdBPIiyL0M
	 MlhenlaonUQDuK4rhAJRy5jqCbLCKQRlNf2wcZoIOLwzay0195hqbqgL6hGzXI0WaDQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797277728;
	bh=bNVXc5lqnlfGcjl6ekKAX4Ka0N1ERDrCUjEGAzcCuYE=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=v8yXDpqdOjXxRRtYoX96KLoqS8QGNLNvZz3+BRLgsxpVnZMvKLnigNvCWywnIoCFf
	 thk66hBlkJPA0H7rnpQZZTODaYpQ8jiQ5F7JFLNCyQYS/9byvY2yk4zyWQzdjgOLkW
	 vTLMtsNDWvLH8M+oQTW4SdTmb1xig7a4TxavlVe0u6DlA0+UQ2rT78qACk9en/F0VG
	 ZlX0FQLgd5agaTuXyKMdojIuYcrCXXnhPaIVF6x467MNC1mXh6nXE329TMisCWdVzj
	 ZAdz+9WvvRswQiI1lZe+9TPKE60JpppSTgdW8eVWI+06NN2yBn3MDaZMkq7vZxcWzY
	 ktPNTNbK4okhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6592606D9;
	Mon, 14 Dec 2026 19:48:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D346372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 22F1440136
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yvEvTThNX9Y4 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 19:48:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EBA2740120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ZxuUT/o8
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EBA2740120
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:46 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so2270936f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797277724; x=1797882524;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bNVXc5lqnlfGcjl6ekKAX4Ka0N1ERDrCUjEGAzcCuYE=;
 b=ZxuUT/o8sa7RCPhUR+jcaus29c3+/NXr42pQDIMipOFSWx/LnBOXpfS9vgldOx2qpz
 k+3NtmLQSvwkP0xmMvRTkSsDAThfgztMl1tx9TgHUPHDp/2MUrs8n+5Pt5cnpnYMAjN+
 CyirlTrEi0orm4E9bptSXJjlcVGsRqAl7JOzRQbF5BPGnDrQPFxwNbtls9Zai+FNp7jc
 t3qH14125sxiVFEq9X+tUmUz6SlCfkVNLNqifkL3oGmstkswrMBC/BwC8/spKYcQfw/+
 6hRbQ5IJ9bPQFqe7YkJGcxciZprL3UysSF5+75bYki4YZpfEAe3raWvD4iITiu8rpTbN
 70qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797277724; x=1797882524;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bNVXc5lqnlfGcjl6ekKAX4Ka0N1ERDrCUjEGAzcCuYE=;
 b=VSZn0r4HcJJXqpX1TeFYrf1QichFKoB4lpVLAO31H53SLsMEC4BxXfK7MpafynOezG
 C6mjQqgdSUEGibmzd6FFNYhwLF9h2+oyeKovhfkNu9e5xbWM9JIXbq/8AgyuaB3jY2Ae
 xgpZGhueI9WGt1FWEZHL853e5g3vUvvAEKa4+pFM3USEOFrdrsqh/nVBQObr50PNp70q
 IdR+ivfoAaKN+SUTVSQHxV6YLPha3KGeFYCwcPFs1RJSLaq5LM9gnzImWn+Dl7wMsm8B
 upJwLmfRMGe5fFg5o62bhow5IvVD4aONTYQh2YyIu7qTozapLV3JgvuMEjntDhz1TWxi
 1bLA==
X-Gm-Message-State: AB4q+uGjQ0flj+C/5H/kwTf5v6wJu2a7vbSQk6yNChrVv6viupMAhRf3
 NqxEgxxv3Du7UgruQguPZoJFzlLKiH+gJEXPive6YNhhda6vNY3aHgUy288GLyLKXj8=
X-Gm-Gg: AZFdTZeHF4P46tZCPhy1/M7cDj4aUkzvkw2owbRI159Mi9aIfyHhSs0rfQmQkx8/mV9
 Rbbb6FgU/NgbG0iMZljOBxI1ZXOo7Tdsy6A6ZVDZh+AZ88obLiJp2HquuD9hNvCsoH//Lie4m/A
 2tNplw2ceZcTTMkdHfpO3zmZ7pvzTFcUHtyFtkGnGU0I0HcpxktCNqiU+A9gWXZ6zRQ0Q92W4AX
 kWZUgRBsnkAHGlJotjXBPCYesSTowqQKo5BdGO1lj5t8Evk7GBcjMB9Jwyt7HhKiMbYKvUUNaMp
 Pec4Fc+R/tHwblex5IbwDTkpN/BOo/7QsIXHsaTBrT2wqqtosEz+FfJxytIKn4S0eeYEa1ewyeK
 oUz7x5bBXHrJe7oZD7KnnnY6xcQj3Wc5xwdxcqYpdJDfqhFPozoVuE7K+I8J6WFPABEmKjOBd7p
 gXv8sceMVHYl8YFIqEaqkZ4y0b8l0d6z7J6JtSNgXuJ4y0SW/wSWenStrCysuXW4Z/LdXI1qcoV
 0oUqJbTT7eIub9JXH0d9qeox4odB7yu4c5P3VIut7H3B9OdezCikY2R4MeWu6NtKbFWDCa5rrAp
 fCCaEBeDDXd3srIGUFY2DnDj3LiBV/cIWcuZeBpzFpM5xPwNUX0=
X-Received: by 2002:a5d:5c81:0:b0:4e4:fcbf:8742 with SMTP id
 ffacd0b85a97d-4e558cca6abmr11087833f8f.48.1797277724277; 
 Mon, 14 Dec 2026 11:48:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e90382677fsm39929f8f.14.2026.12.14.11.48.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:48:43 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v2 0/7] patman: remove the modules buildman still uses
Date: Mon, 14 Dec 2026 20:48:35 +0100
Message-Id: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABRIIGsC/12Nyw6CMBBFf4XM2ppOIfhY8R+GRacdpEYoabGRE
 P5dQFcuT3LuuTNEDo4jXLMZAicXne9XUIcMTKv7OwtnVwYlVYlKXkTgzicWgx473YtTo63RRUl
 NfoZ1MwRu3Hvv3eovxxc92IxbZDNaF0cfpv0w4eb92ij/2gmFFBaJc8KCsLQV6enpKPDR+A7qZ
 Vk+PoGzgb8AAAA=
X-Change-ID: 20261209-remove-patman-7fadca46bf38
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>, 
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Johan Jonker <jbx6244@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797277722; l=2952;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=unLwHAKpaEJilvTkYYvNccX2lziimu4PuwL+jbllG8w=;
 b=Vomfu3/fJCkecIf//mU61gWY9X4BqoiAPtGFC8pxvdjvgfIqF5bLGAxZ/i+72/MzdZW62EQ5b
 18FDjs1PEWlAP/eosEYYxTeUkWGTqYw2zD2b8eeCOg9KDJ0nhOXjO7q
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

patman has been maintained outside the tree as 'patch-manager' since
v2026.07. What is left in tools/patman is a stub plus a frozen copy of
the commit-parsing modules, used only by buildman.

Patch 1 makes gitutil.log_cmd() ignore log.showSignature, which fixes
the commit count in buildman, and patch 2 adds a format argument to
log_cmd(). Patches 3-4 drop dead code in buildman, patch 5 makes
buildman read the commit list straight from git, patch 6 fixes stale
references and patch 7 removes the modules. The stub that points users
to patch-manager stays for now.

The patman references in doc/CONTRIBUTE.rst, sending_patches.rst and
.patman-defaults are kept: they are about the external tool, which
still works.

Tested: buildman -t passes at each patch and buildman -n -b lists the
same commits before and after. The other tool tests are unchanged.

---
Changes in v2:
- Split the determine_series() cleanup in two (Quentin)
- New patch 1: always pass --no-show-signature in log_cmd() (Quentin)
- Add a format argument to log_cmd() instead of patching its output in
  buildman (Quentin)
- Collect Reviewed-by tags
- Link to v1: https://patch.msgid.link/20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com

---
Guillaume La Roque (7):
      u_boot_pylib: gitutil: ignore log.showSignature in log_cmd()
      u_boot_pylib: gitutil: add a format argument to log_cmd()
      buildman: drop unreachable code in determine_series()
      buildman: stop returning has_range from count_commits()
      buildman: read the commit list without patman
      tools: update stale references to patman
      patman: remove the modules left for buildman

 doc/develop/python_cq.rst      |   1 -
 scripts/pylint.base            |  16 -
 scripts/style.py               |  12 +-
 tools/binman/binman.rst        |   8 +-
 tools/binman/fip_util.py       |   4 +-
 tools/binman/fip_util_test.py  |   4 +-
 tools/binman/main.py           |   7 +-
 tools/buildman/control.py      | 122 +++---
 tools/buildman/func_test.py    | 129 +-----
 tools/buildman/main.py         |   4 +-
 tools/buildman/pyproject.toml  |   3 +-
 tools/buildman/test.py         | 111 ++++-
 tools/dtoc/main.py             |   4 +-
 tools/dtoc/test_fdt.py         |   4 +-
 tools/patman/__init__.py       |   5 -
 tools/patman/commit.py         | 114 -----
 tools/patman/get_maintainer.py |  64 ---
 tools/patman/patchstream.py    | 922 -----------------------------------------
 tools/patman/series.py         | 487 ----------------------
 tools/patman/settings.py       | 444 --------------------
 tools/u_boot_pylib/gitutil.py  |   8 +-
 21 files changed, 208 insertions(+), 2265 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
base-tree: https://git.u-boot-project.org/u-boot/u-boot.git next
change-id: 20261209-remove-patman-7fadca46bf38

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

