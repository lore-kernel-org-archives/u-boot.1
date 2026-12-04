Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DEA606A32F
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z+RE2IN2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S51927hT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1033240EEB;
	Fri,  4 Dec 2026 18:15:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SfSAbI1QIscp; Fri,  4 Dec 2026 18:15:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3B7A940ECC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408128;
	b=cDonnF9ZFVub0j1HeIdKQ9E+/2vGo/xfxlTAlov/ZLMPGRs3YzxndXMfH6lP5D9s2r60
	 c4No8a6l7dk1OkQS+gCaWi7560NHx8nsVFczuJytxfG4g20k7nH988nXHISYaajSbS0Wd
	 aQJ9x7olQrxAb35u6o580V7eEkwBVa82F6AVAR9BWYiFkbgzLFhrjwgXd8sA0C0aL3rMu
	 UDH3TixJXTal+VlpAdO2zTXXUC9z3dgfL9TxLt3ku0uUjBu+3ADI0Txru2XOmlGpErY1Y
	 HvVZet09q26h2aAWGqFb5w7ppK/9cIyFSveafT6xrdeJCKNC/5WQcyWJ8uRDxtijfGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408128;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Af4rUGnN1jEVlkBTnTmNoklhWy+Rbnywbvdnj7Fwi/E=;
	b=MwOhK7cD2Tceq/GfQLmArgJTrTvrUP1uYyrEPzMy5CQCW9UlYQbQ6RCwxvRT8ON7ZBDZ
	 bkRWw2k9MfGoDoiPiYa+r9O05Yh/+uH96c+9RmUtkHT+NfEZp/buAETZ0jZ5VA1YHtu7H
	 85Pl4NiF8wk4kwSWe952xHis3+gV4NoaqEBkmSMgZIQ4Q1RM4KD1ldLju2QFmvPXWGPlE
	 ZkA3XRfgXSx+FhnwWd+HVW5S9nGZWJ02rSwKP7IwHqHl0uCu0mcwkburw4DRh6ho38DHB
	 dur7nDziBxTkgdZf5d24YIvHiQ/+EAel6j/zpHrkTPM5fi7jCrM1ENLhwG0gcfHpW7g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S51927hT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408128;
	bh=Af4rUGnN1jEVlkBTnTmNoklhWy+Rbnywbvdnj7Fwi/E=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=z+RE2IN2wsjAvetcCyHQOeTbs/q6YktkiAXZ01lYH8Qg5/fgMo08wwQo99ulNbPQE
	 Zg8lw45D/IdolbhhHHYaYHOuRvzxoI8BXWgxsA7gri3WEIgYjBHyA8ydevfizY6fzX
	 roWSy7JYxh7wOBO7C4xEzKykzIyatUX40L+5Yr0Oj39c2zok18iVKLxTp8quyWlyXS
	 mwpXqQcA4tnO31CNlbXpzxI2HOI/0qilN4FSYAHGNOTOTChvQJ9UPzETmAPdRYgZy0
	 xWjm2TNUTmSe3xG7Vyq0rToqe8CifIq8qigeJ36AeQBLM5WwN0TtVhH+R2CdyIB6x5
	 y/0gIAVkdOH3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B7A940ECC;
	Fri,  4 Dec 2026 18:15:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C20DBF4
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:11:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5DDD040EBB
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:11:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aCyGT_sbUEpd for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7ACFE40EBA
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=S51927hT
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7ACFE40EBA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:11:40 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so754530f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796404299; x=1797009099;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Af4rUGnN1jEVlkBTnTmNoklhWy+Rbnywbvdnj7Fwi/E=;
 b=S51927hTcYHbJT19qDjH2hj8sLhCW698btENmDWxKg00zK1ozGhqCMAdYt4txMzA3O
 uNVPAJQgs9lkuDH0pxwq/rhzpHXbWAnccpy+RlykyC5xUwAdBeve+0s86KRgZJymBXCI
 LRgvAiC9RqqXsynCIKpvMjmP7cMig4QNQuUSnlL4RWiXovjKD38LRSuAD99mv2AxaIa0
 zDQvPwIDh6KfDzQWAyYEMT6HJep9IwtQoOXEa5Ae83qtktCtiKHXtRPb3EvZX8lOBlq/
 dnjjL6Egq2ETpCalCKvuYMZbBmFba/eKLKIRNNNuOiWNpGRyHiJU2ENi2OZbialfMDT6
 vb+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796404299; x=1797009099;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Af4rUGnN1jEVlkBTnTmNoklhWy+Rbnywbvdnj7Fwi/E=;
 b=XGehDbhz1gn2bAFB3v2jwYDeAbDaKW1682LYmuMDVS86GtPb00+S81G7MbudZischE
 es8SM+NUHkV3yQHY5Q2BUooPxEUvcVttgLC95aGdNzBPrCn07iYlWK7liYcxJaMSCWtS
 +LAE/orx4pZwIQrtLiVNWLXfZq9TO5wI3C3aLH8djnvimx0KPIY8DM+6fGtUQoryb60K
 edsnKqxn0aqbN75KVkM7asAdBcdvhHM0W4Crwo9AA6ozOx0E4m3h9Jrv2QAdgH9wB5/s
 5CaVjoiBQoFvt9kMSPnPEMBEtgZpzUD82LwqCD2HMR0TP4VwrgvhW+mOj/jc+4rbRRgp
 HXmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFPRGL+QSpVw+B3cjv35NQpRV6c7gManTjDWXRK23wvPO0jMqqUS6Xsfo1LQluwZ+C77x0d63s=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHgZxXkj50rmhK4uY1hQIgtBO1fVri0bjKhzzCkOovoW2siKtYe
 DuMg5SA7a08Q52rIVS7HBHMNOik2qejRd1IdBFvTa5vAPVEL/TfnNR+U
X-Gm-Gg: AZFdTZfEs71yv8O+AAeiTFXG1bqBuA6ID4JCPZ6QSUSBpDEH9Mf9Tzq6LSAhJipnNMy
 NAf2/j9Zn4TCJOGrrzopMTX0+RTZ9aFOi4OU6wJuasJ5ZgpVDzCfVYy+4pwo2SLYaBV6XVrekuj
 xOYuy9UYTICRoq69p1NW8WaaoiMXAlZv/LqxSojDeRP6LlbefsNuyNSzb8o4PsyhFvJl2UbND2V
 zl8jJ2pnjdyKh2mx82nDZFa7z5R8ikydqlL0CllkNisRcsop2tW/B9VQcQdbAGPgAk3x4WOGxzZ
 AdR5RPCleVCMmuGNYTlqq6vGVy7SGIEzn9DULYkaNXO/wawfOwhkBGX7jSGQbkJDIDxVzifTTVG
 5wS/+NNYQQAGh5TWeL5jk8eeuu7nrJj+gV4PQLQPDJo12eUxi0BQBpFcgPYckFZ1Axg8sqS9J7o
 jp9vyOsQ1zU1ydR+EhGGHpCCFghSJt0MQKTW3JMVvWQ5jiUhxM4WwNi67cfMqYSlLvsltM5hb6q
 C0LAE4SoY74P5sHb2+4fxRZdb1CnfAaHJIa49byMVodGvbgX2fS0H0jECkRO1E4n63YP7LmeAhU
 cJst581OnglLJYXtP5bgIazSqkVmTPCxAirnoa1HFyM/Iv7grZX4vA2fj+rKlM2mnp29sDUTquJ
 +pHu9BhtN2xem
X-Received: by 2002:a05:6000:2c13:b0:4ae:f6b2:9fa4 with SMTP id
 ffacd0b85a97d-4d1ec634b55mr5299282f8f.47.1796404298976; 
 Fri, 04 Dec 2026 09:11:38 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm6496568f8f.36.2026.12.04.09.11.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:11:38 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Subject: [PATCH 0/2] watchdog: sunxi: Fix reset and 'wdt start' on sun5i
Date: Fri, 04 Dec 2026 17:11:34 +0000
Message-Id: <20261204-sunxi-wdt-v1-0-3b3b70b640da@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDWpUsRVxIKaMhYlHX+JuLti+
 SUv7wJGT8hQRRd43IlpdgFJHIEZWzegoD4YlFR5omQmeHMniaNfhdZFqy2WMpUlhH7xaOn8XnX
 zm7duQrO+A7jvB3Tcfg9tAAAA
X-Change-ID: 20261204-sunxi-wdt-557a5fe80308
To: Andre Przywara <andre.przywara@arm.com>, 
 Samuel Holland <samuel@sholland.org>, u-boot@lists.u-boot-project.org
Cc: Stefan Roese <stefan.roese@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796404296; l=1542;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=+I2tCdskZB7yGDcgJWzDoH7dFbyNvVG7irF3VVlUPt0=;
 b=wt0r1VQuupyKfbu5QJpKVMjwqKJ0HAWuU9hyizqhAfMokNe1akzpe4RlMefuNi5YbRTsGrvPC
 u0dOircQx/kA6VJU6HWWcG8uelqQ/E+AF+7A/3kKLU//Ta/Slagiplg
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Fri, 04 Dec 2026 18:15:16 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello there,

two fixes for the sunxi watchdog driver, found on a NextThing Co. CHIP
(Allwinner R8, sun5i): 'reset' sometimes hangs because the watchdog
doesn't fire, and 'wdt start' never arms it, because on this watchdog
block an enable bit written right after the other watchdog writes is
lost.

The first one brings back the loop that the legacy reset_cpu() and
Linux both have; the second writes the enable bit once more, 20 ms
later, on the sun4i-style block. The measurements are in the notes of
each patch.

How these were made: I developed them with an LLM coding assistant
(Claude). It wrote most of the code and the commit messages, and ran
the builds and the tests on my CHIP, over its serial console and FEL,
under my direction. I decided what to change, reviewed the patches
and the results, and I'm responsible for them, hence my
Signed-off-by. U-Boot has no rule on this yet, so I followed Linux's
Documentation/process/generated-content.rst and say it here rather
than in an Assisted-by: trailer, which U-Boot's checkpatch doesn't
know.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Filippo Falezza (2):
      watchdog: sunxi: Keep re-arming until reset
      watchdog: sunxi: Write the sun4i enable twice

 drivers/watchdog/sunxi_wdt.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)
---
base-commit: 592f30997f6cd294ca04a9e6f0066f075659c0a1
change-id: 20261204-sunxi-wdt-557a5fe80308

Best regards,
--  
Filippo Falezza <effeffe99@gmail.com>

