Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21195606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0X8LhnNg;
	dkim=pass (2048-bit key, unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=c4T7ADzm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2F568101A;
	Wed,  2 Dec 2026 13:56:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id igF2ke99Es27; Wed,  2 Dec 2026 13:56:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 849EC80FFE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796219782;
	b=XxCioDrtHkjhshiSEGRDKhIL6B7KZEON0128YgbGrjeroDsAIL+Zs56IJMEluyio+4DL
	 KwRNT3NdMYX2UfPmt0QGdeHr2CN8rsd3mZI5qcjhonhOMWvK7fNBJE9zdoCG+uqCPiuN+
	 Z0VSJC0QXdgqbcTDgxRrYariP5RXRtIj2ctSUgjZKSM99BUU/Lw0lsRim7/pA5g8XlavU
	 f44+zHbpTRLEclhu5a5WPnHAAwuW1+NSFgZf4l/tiCwuEy7YcP3ZbLdPIEcrQb8GU7lHb
	 Ni198l3NSxkeaLruPRb+c0TQguL0hdBEb/hoekl1gF/uhfkFNAhzYg6xeo4ptpqoMrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796219782;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0cXHkoODxjrAEaQoCGrXycu3VKjElx6q5APt08Ty12M=;
	b=K7H4uRs+iDuDs40STASoaJijP55wSDCNcgujiQJMX84hPLLnsea3QFouzyG0fpr7p5op
	 gYm+rQSI6AMnWVaFrAbDPSxakCEkvFM+yuruL4l21R2g1MFuAd5Z89HXOvjnvUWZv+iWg
	 Fpb/PA2+v0d0Ro6q3wI8j60NocPriGt/1/jiMORv0AgMpvEZ83d+HBxhPMuASGHtjAgRc
	 UKt2eE9HAmmj8ed7C4p0w6fl84lLCc03evVT1atY4c7/9HihrOP+si9pvn5z6X31YPfcZ
	 59EDLD1nEEaPFlsoPFloDi7DVLCdUqzkmckdQ2k+LNvNeFuIvWX+WhJhdhuKCL5RBBg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796219782;
	bh=0cXHkoODxjrAEaQoCGrXycu3VKjElx6q5APt08Ty12M=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=0X8LhnNgxMNhCVY+8QnKb1VSUmC2qJkdiPL/JZFKz4idsdoOJ9WDpxUHnhtZ7qXtZ
	 uToYsI9g2eCw1xc5hZp42TRhtU5OxeBYj8An95xcxZZjCZ2dHtaUHc6Mp2EtoBO96g
	 A+VVG7RgPSDciAP6qk9zKGEw8+Xw8Oigt3yw76VFjb5Axo6MONPNfe+Kxf62wtkJTx
	 +AGY/+cVjonvbL3W1dztVKMNk90GFHcyte5MGFAxbyg+F9HHksDJlg736Idn62Cwkr
	 lO1QruOIgSaxDNGr2VqYgzslgHzOjvu1WTAFt5hzCj4nlKKpFJ2RHxnA/29xpDVsNa
	 /uKiSJhX+xpCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 849EC80FFE;
	Wed,  2 Dec 2026 13:56:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 340863D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:56:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 254266078F
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:56:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gOyBTERiDUh6 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 13:56:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 03722606F0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=116.203.77.234
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.203.77.234;
 helo=mail.fris.de; envelope-from=frieder@fris.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256
 header.s=mail header.b=c4T7ADzm
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 03722606F0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:56:17 +0000 (UTC)
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
 t=1796219773;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=0cXHkoODxjrAEaQoCGrXycu3VKjElx6q5APt08Ty12M=;
 b=c4T7ADzm/XnPfxbrh8dMQFnYIk1LJbc3dl74H64xnDLL7afgjL30E78i92k/5Y23VMKi4Q
 LQYA9FtVhpjkKqAFao8JAtSXC9V8wBFTBhbi+cTZXhjXaxrQedxo89GxA7LD6nSN88Q5vn
 AnnRT284g9d6KJEyw/GxM6JO1vJYS0hRrj8Yq2pdQID+gfcZJY4DZgYG68IMd6xjgT3A34
 wWL3cqShqyCB3+bUTXWidhR4fc97XWY9so4fAx+vEF4QOHQmItgpGUetge+YX27iD8xgSo
 r9TWo0EGdXNcaXIn2cDW52gJJ0DtA4nQbFpj7fetH0gWN3bHG06sHnE6VmpVpQ==
Date: Wed, 02 Dec 2026 14:56:05 +0100
Subject: [PATCH] usb: ci_udc: Clear endpoint descriptors on probe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ci-udc-clear-desc-v1-1-80ce059844f7@kontron.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqDQBCE4atIr9PgCD7wKsGF01OJLWJkWkUQ7
 56J2RR8i/pPMkSFUZudFLGr6WdOcI+MZOjnN1hDMhV5Ubk0LMpbEJYJfeQAE/aleDSVyx1qSr8
 l4qXH3Xx2f9vmR8j6C9F1fQFuu9/OdQAAAA==
X-Change-ID: 20261202-ci-udc-clear-desc-b5cbe86101e7
To: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 =?utf-8?q?Petr_Bene=C5=A1?= <petr.benes@ysoft.com>, 
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Xu Yang <xu.yang_2@nxp.com>, 
 Oualid Derouiche <oualid.derouiche@kontron.de>, 
 Jason He <jason.he_1@nxp.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2430;
 i=frieder.schrempf@kontron.de; h=from:subject:message-id;
 bh=ie1fUquzlyqQOHa/FxnMNmWhJnUq/+1tAXWnoG3JCr4=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtAucbm9fFX1pVddY11L33lZGRneb0Wktk7dda7qslsW
 +QcewI6SlkYxLgYZMUUWaT4LV7bmsX6yB+rjoKZw8oEMoSBi1MAJpLlzPC/4pWM5auwzT/2FEeF
 rZzcspjj0keH/N+HpqxqzGky7zD4wPCLea5zewL/yrvbbav71z6wnZnr8V3O5/UDwTjRR+Um5/V
 4AA==
X-Developer-Key: i=frieder.schrempf@kontron.de; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Oualid Derouiche <oualid.derouiche@kontron.de>

ci_udc_probe() reinitializes the per-endpoint state (usb_ep, queue,
req_primed) for each new gadget session, but leaves ci_ep->desc as it
was at the end of the previous session.

This can result in a board reset when the "ums" command is aborted with
Ctrl+C and then restarted.

A session can end with endpoints still enabled. When ums is aborted,
usb_gadget_unregister_driver() ends up in fsg_disable(), which only
raises FSG_STATE_CONFIG_CHANGE for the mass storage main loop to act on.
That loop has already exited, so usb_ep_disable() is never called for
the bulk endpoints and ci_ep->desc keeps pointing into the descriptors
of the gadget that has just been unbound.

Since commit 6a92e9827650 ("usb: ci_udc: Check ci_ep->desc before use"),
ci_ep_enable() rejects an endpoint whose desc is set with -EBUSY. On the
next ums session do_set_interface() therefore fails to enable the bulk
endpoints and leaves common->fsg NULL. The next request from the host
then trips the assertion in fsg_is_set() and resets the board.

Clear ci_ep->desc in ci_udc_probe() along with the rest of the
per-endpoint state, so each session starts with all endpoints except
ep0 disabled.

Fixes: 6a92e9827650 ("usb: ci_udc: Check ci_ep->desc before use")
Signed-off-by: Oualid Derouiche <oualid.derouiche@kontron.de>
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/usb/gadget/ci_udc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
index 53796887dac..399f4ae4fe9 100644
--- a/drivers/usb/gadget/ci_udc.c
+++ b/drivers/usb/gadget/ci_udc.c
@@ -1115,6 +1115,7 @@ static int ci_udc_probe(void)
 		       sizeof(*ci_ep_init));
 		INIT_LIST_HEAD(&controller.ep[i].queue);
 		controller.ep[i].req_primed = false;
+		controller.ep[i].desc = NULL;
 		list_add_tail(&controller.ep[i].ep.ep_list,
 			      &controller.gadget.ep_list);
 	}
@@ -1125,6 +1126,7 @@ static int ci_udc_probe(void)
 		       sizeof(*ci_ep_init));
 		INIT_LIST_HEAD(&controller.ep[i].queue);
 		controller.ep[i].req_primed = false;
+		controller.ep[i].desc = NULL;
 		list_add_tail(&controller.ep[i].ep.ep_list,
 			      &controller.gadget.ep_list);
 	}

---
base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
change-id: 20261202-ci-udc-clear-desc-b5cbe86101e7

Best regards,
--  
Frieder Schrempf <frieder.schrempf@kontron.de>

