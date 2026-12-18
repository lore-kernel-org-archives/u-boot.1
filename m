Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33DD606A683
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d/E7kcz3;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i1aMf/Pg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB97B822F1;
	Fri, 18 Dec 2026 09:48:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QFoaiu9qMTdw; Fri, 18 Dec 2026 09:48:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0D563822EA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587289;
	b=Od/oRrwwIsXiRtMNDWDk4mJ02E3UYeMHbkcBnf/b7Nq2iR0CkhSVYIEjsnvaC+s44wYe
	 MenaYY263eCNr58mMBrPI4DtQeOas/DXUgXMZroNRftYSdxrGsvvi5HhvD5rW3b/i94nv
	 bSdhRvEz1Q4fizaxT8BE3SpS7mR58dVS7//smaUfmjijGNZ9NW4RFDOYOJlW3OmTeqWua
	 yCrL0iPuj7zJ+IzSiv5N/YHFLqw1Y0C1ADZKxpnswnCKdWzGbJUFEO0tcSxln0SeZ+M8N
	 H7ui4HtCRDzhVYOw5pLtpAMClXMWvWRVTMOfn7zND0q5YR8WolZt5Jw6szjCFL7Oq9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587289;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=qur/TR2ZVZMmhHZ8TH6reUCMvkUoe6Qnuh3gaGyzAxI=;
	b=AOj1jcFt1tlIMd3daNcntN9u9kIVxFDEWEmaFVmuz808GnnhfCTOgSmvHa8Y7I/LY9qb
	 mx4SguUJYq+rQI1mjJPDWJUVGE5jDApNdUAWQvZxgaIf4dbFLBQpDWMcaIgfq1ScHqKM0
	 LZrX+Lblg+JssDMTBa0Y/iqMIQGr096+QsbLpIzxDzNp/YOdCt2lWLnxAEywGTnPRwFKv
	 eDod8BAmsV2QWEBSaoPAZMPVQxWGO/4ML6yOJPJ8lDvlbH4uP7XOhGh4JKCQ5Ns93WHNf
	 Wgw7kN3LpyYEDb5Tz5fFJeUmxiOmi0PYAn/1mZA+6/HqHTxeHZWYEJsf1XQhlLCPDug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587289;
	bh=qur/TR2ZVZMmhHZ8TH6reUCMvkUoe6Qnuh3gaGyzAxI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d/E7kcz3dwPohBQvWslJhs1n571RJUaM6wcyykKkk7cTdH0PbqL9j/AqlfI7R5rJs
	 t+bbvh5hpSQV+ym+IESVvv6D7++DFV4KqmeVdpFnznkx8f/4mBBOGAPTjkSX0v0D6k
	 GgjZ4VFTTXCawW0OG3zwy2yvtqbQD5bE6YmMvz7wlTGJxL42Nvj7q6cywJBg8t9nbV
	 yEDmI2lqCCAmbUJrtTXLW09C7YQ6N4vba9H4lOfuTlXtIWyczS4q6LlTbbSRmLJL2J
	 FqMb53Nq4PRUsjcyyl+Dq4z1Awl5WlYapksWxLOsAQSxiLht8LNKhShDziLIzKH6y5
	 /Wuv96Mh1vdsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0D563822EA;
	Fri, 18 Dec 2026 09:48:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C8E65169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AEAF8606E9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NntIVxl7JJum for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C6EB1606DA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=i1aMf/Pg
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C6EB1606DA
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso1195245f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587276; x=1798192076;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qur/TR2ZVZMmhHZ8TH6reUCMvkUoe6Qnuh3gaGyzAxI=;
 b=i1aMf/PgRo9N5BnjaJoP73Ga6NKh4uOogO9kA5p4Xnz/E+cpQDjb+JytRqVslDD9RU
 R49liIS9CYzOOpASX9zSZIjaBCYFAHOz6KyMENQFeVrBQW1SwD9xh98jN6GpQqgCG3K7
 SWRbTHvPIF+BnrO/yajlVQUYOQyXhpo75uCsJJZ2kzD8pi6BpUwMSoLBZuxW9V+pfAid
 ebTWFtcCN+kW3zbpZ8jxulwu89YE9ssGcq8GenD6xHopDCYkHWYbrsTTP2i9DVFlso+1
 Bbpnigv01hP1GZ5tYz3GJKNKHjsunff0d8ePIF8Yvaj+nNtB4kPpFirepqFZOlllethn
 dyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587276; x=1798192076;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qur/TR2ZVZMmhHZ8TH6reUCMvkUoe6Qnuh3gaGyzAxI=;
 b=I4hT+TABJi7bxZvZiSVTVdtdD6Dv5IKp466AhdRfykoPpyukD+010TG/lJFQ9l83Ln
 8oxWLN9ZGcEY4d76eKA/wQX4UXYEfTh2Hn6Ve7Avr0E10wt/5Awf0rZPJhILAbBtCHcd
 4iqF6+PEyNN1mU8xnAh2g4/7eQMsQWKqC0rZ9xRCNWqZJfQeA0qXJfHyqv6wGapcG+R+
 ML2EV4+Q7I4k/CdOTd9n5HfAP23vIIMFNJ7JtBvXOw1WByVi4QZBGANp3ZSHgskNLjVL
 ww6JvSy617ViQhxjN1uaAPDo+WSGSrCC2uIVsgPfbSR6PvDklM9OIfp+hVpD25UyFMWM
 z64Q==
X-Gm-Message-State: AB4q+uHjfbwBI7YdfVQCBd06UjEVozMmv8qGoIj9pIwDMxuEkl27i2j0
 cK1grjvACNHIV1dOtwCikFVlBOIkKj9YyQ+u7kF88F1elBeD1UMMFiAFkiFasKbOrpE=
X-Gm-Gg: AZFdTZfWWXKQTqjp9S1JoNrU/RXe0KWaMIgFyMLlJEM2N7F2m9AOVTM6JR1vja96hM/
 qv3JItkMJzzpEhfIBerze786PXhYUtnFHwpSI/TRA/5BsBIVfVPoBUTjpzXNV4TXpf+fTfK1Fl+
 a3mi8YorzSmjZe1b37hmCorChth2yrNHWTWwyXrPZa2LI29MD5pW4Z5qqCTYpyD9gPD4oUcS+fR
 18i7ySDA0J0ZNe2pKla6BvpEyD/tXoXcpFfnOj3StsRF3a5NfPu3qGF5/athom1gmUCEZL639Ka
 fbfk/qo9CVe246/T49MThrXaEWygYPm3btpIgXkr05vjK1TliQRQaNSklRfXdd+TxEHhEYKPvfY
 kkRzwH7dlgwtfQzxpTLm5+S3/X1SjmYPSrlMeggftEpKUkPTlcwAv31B4S42uDQPyORc2AX7ztc
 z+PQAU6PxbrwERYKqkjVkbUx2QyXTGJv0Nuqhblktw2A9kSc9xZ7j0L5xpaEcSoeMjcWFSNBtvs
 4y30DuJmlW8Ls/nLgFpFozy0LT3F4D2JprEKObK8CNRZ1sI6QGWXCsPIqgS1XO8CPgQ4SVQH2hI
 R6beR9wDMml2+FoNSij5nDvkPKEo4bAtabkFew44OrXMY31Az/X+NiHJPl5GAJzoFINuCOxpyl9
 srWR6RdbCEZkNzw+GifG4JXo=
X-Received: by 2002:a05:6000:29d3:b0:4e8:cea6:2451 with SMTP id
 ffacd0b85a97d-4ec1c92bd6fmr6026157f8f.18.1797587275683; 
 Fri, 18 Dec 2026 01:47:55 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283edsm17228661f8f.42.2026.12.18.01.47.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:47:55 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:47:53 +0100
Subject: [PATCH v4 6/8] env: flash: Factor out the flag update of
 env_flash_load()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-env-flash-erase-v4-6-65d35a7f7e67@baylibre.com>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Weijie Gao <weijie.gao@mediatek.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Fiona Klute <fiona.klute@gmx.de>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

env_flash_load() unprotects a sector, writes one flag byte and protects
it again in two places, without checking the unprotect or the write.
Move that into env_flash_set_flag(), which skips the write when the
unprotect fails and prints the flash error when the write fails.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index fbb66ac2a4e7..2340926b07a5 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -252,6 +252,23 @@ done:
 }
 #endif /* CMD_SAVEENV */
 
+#ifdef LOADENV
+static void env_flash_set_flag(env_t *env, char value)
+{
+	ulong	addr = (ulong)env;
+	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
+	int	rc;
+
+	if (!flash_sect_protect(0, addr, end)) {
+		rc = flash_write(&value, (ulong)&env->flags, sizeof(value));
+		if (rc)
+			flash_perror(rc);
+	}
+
+	flash_sect_protect(1, addr, end);
+}
+#endif /* LOADENV */
+
 #else /* ! CONFIG_ENV_ADDR_REDUND */
 
 #ifdef INITENV
@@ -316,26 +333,14 @@ static int env_flash_load(void)
 
 	if (flash_addr_new->flags != ENV_REDUND_OBSOLETE &&
 	    crc32(0, flash_addr_new->data, ENV_SIZE) == flash_addr_new->crc) {
-		char flag = ENV_REDUND_OBSOLETE;
-
 		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new);
-		flash_write(&flag,
-			    (ulong)&(flash_addr_new->flags),
-			    sizeof(flash_addr_new->flags));
-		flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
+		env_flash_set_flag(flash_addr_new, ENV_REDUND_OBSOLETE);
 	}
 
 	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
 	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE) {
-		char flag = ENV_REDUND_ACTIVE;
-
 		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr, end_addr);
-		flash_write(&flag,
-			    (ulong)&(flash_addr->flags),
-			    sizeof(flash_addr->flags));
-		flash_sect_protect(1, (ulong)flash_addr, end_addr);
+		env_flash_set_flag(flash_addr, ENV_REDUND_ACTIVE);
 	}
 
 	if (gd->env_valid == ENV_REDUND)

-- 
2.56.1

