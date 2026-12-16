Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E88D606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qaELPTyO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCHcOiW/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D696F4108D;
	Wed, 16 Dec 2026 15:58:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tNb_DDfuHXpi; Wed, 16 Dec 2026 15:58:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4123F41076
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436713;
	b=tLq8QEDKCX46tmV6OsSLUOpOvS9q0yYLSEBhKcX8iLiCI3rYd8Pso3jfZXJXnRVrgjt2
	 giy5kHCC2fXmoYRGcA7oy2mmortJA+IkG+ToXSJBlp++sqzZfBb8z75VMP34nrGklpmIP
	 zLo/XhmLh3+haJ6mU8jNKAuEYl6GwMElS4JpJsd0iANz3qLU6l3bYgxynjOzCd2srq/+n
	 Wbb9+S+7LFxv5a5gjm0K0qZUhz+nMH9JrNKaGbhArsLjIA7vvuaqxRN4zryuTjCYnjrUr
	 c9JgMaAzP+DwUuGCAGmYvK9PBhp7/UJ0oRz8Ef428DRGCV34+mg4nUvsHMmQoLoIu3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436713;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=JvAIkmAjso5rIXHAWu1mVIW3Hey9L3tiYopEK0w7pdE=;
	b=CuG9xabz3L+cDKNAsKORHAlu0r4AuCKJlESn5FgCklGwlyR71/iBJQ3j+RuABkqzX2aW
	 LIXzBwuMz0+0eOK9zXCc2CYnF8+ElQoGNlzZPTnhRON6ZWsijDPeI8D6TJhpT5xXN6t13
	 W6XCTdNnrRNEkbYoog4LVyBXjScwnZak1WIUtamktyJCMWF3KvG5szzBCt3hd9B8sE6Wt
	 URoFN5kO04PMbQWL5kt4uoi16jrKKwhXSkmN0MT6+8rtZcL6RqFeefkULtn44q/E2rdeR
	 3SqJspFPjdNI51Wh86xk8HBRKuSZXqUjVuP6TbO6qk3+wGsg+Pn26Cw4UxfogJoz51w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436713;
	bh=JvAIkmAjso5rIXHAWu1mVIW3Hey9L3tiYopEK0w7pdE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=qaELPTyOSN3nP8E9UG453V/Pox5RATm2HHxDVouIy6+T5GgZyGIcLX50kU8ZpPiCl
	 hmhroYdWKGj1HYHNzIF+cNBjcHXPNZYkDi+JeNwiYZA4JFXp+Ru7Mr9qtRHR4viWpI
	 Oa1K+qAnmoLpE+RMrKsGl+9gBf8M+Pir4b/acR/AQJ1Gta9ix7MKr2Lwue0chzHSAD
	 L+SsDj8HdNcFYMVNMW0zRPMCC8ffnjqnzH3BfJebzJd0FBDbhDpq08Uc6ZWVEaiIvq
	 Sm+HdgzMfC81ih6nC4nJmWkfFj8Gtc3mpMLursezpYkI538zGhW/B1hvrtuz6PHS5N
	 10HVvWPKEuy8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4123F41076;
	Wed, 16 Dec 2026 15:58:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EDD6F2FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:53:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D3C9D405F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:53:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VGAz0R846bJw for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:53:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1B4FB40150
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=eCHcOiW/
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1B4FB40150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:53:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BB94262B6A;
 Wed, 16 Dec 2026 15:53:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AA6C01F01562;
 Wed, 16 Dec 2026 15:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436381;
 bh=JvAIkmAjso5rIXHAWu1mVIW3Hey9L3tiYopEK0w7pdE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=eCHcOiW/mbBdOy4nXDF8+CdDSeNj+givskWErVGuXSonm+3r3vRfV22AlzOTbTBxe
 jko21KU+yPAfwxm41JwDjZioL9HIv/AJ1fsYyEoMp1OvYm3B9B0RJ9LuihhItqFK6k
 A3iGqiBdC9kL67itC6ntuj44RikuMZ/UiCcNS8Xznjl/GQUxLbA1bFpgaOB7yji9+9
 aWFqXDVeXd1UuXe6iGrprmqlCqfXYZFePERSv2l2avAdUKPkoSo1XswRqzKfXT7vhu
 0oSox1YxVU0RPClXJmcq6F7RK7BywsiUhsMBc6h/PKIJGrht7Oq4n5pjusgFNA0RbM
 P1YfmOLRskSMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 32278547B3;
 Wed, 16 Dec 2026 15:53:00 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 16:53:00 +0100
Subject: [PATCH v2 2/2] button: qcom-pmic: resolve linux,code labels during
 bind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-qcom-pie-button-fixes-v2-2-3bbe9669c42e@gmail.com>
References: <20261216-qcom-pie-button-fixes-v2-0-3bbe9669c42e@gmail.com>
In-Reply-To: <20261216-qcom-pie-button-fixes-v2-0-3bbe9669c42e@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436379; l=1976;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=XzM7jT+6j4LZdtrIF6FFIHaALJuxfFmMq5ncsyF0Txw=;
 b=T5Nhc9VyjPQ8aG5UXQtsi4T+wz3mezLidMN28iaD9lFkh5RtqmlxBa8RUqz1bD4a+v1gi6Egs
 QUuO2tsb/oTBX/OpwNfK0vuFefzH3radG+TVX/RjcEZ+ch1vgewUZk+
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 15:58:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

button_qcom_pmic_bind() sets uc_plat->label from btn_data->label,
which defaults to "Volume Down" for resin nodes. qcom_pwrkey_probe()
updates the label from the node's linux,code property, but
button_get_by_label() matches uc_plat->label before probing the device.

On boards where resin is wired to KEY_VOLUMEUP, button_get_by_label()
cannot find "Volume Up" until the device has already been probed.
Move the linux,code label resolution into button_qcom_pmic_bind() so
Volume Up and Volume Down labels are accurate before probe, and keep
only the key code conversion in qcom_pwrkey_probe().

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/button/button-qcom-pmic.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/button/button-qcom-pmic.c b/drivers/button/button-qcom-pmic.c
index b823490d..2fa75c62 100644
--- a/drivers/button/button-qcom-pmic.c
+++ b/drivers/button/button-qcom-pmic.c
@@ -149,11 +149,9 @@ static int qcom_pwrkey_probe(struct udevice *dev)
 		switch (priv->code) {
 		case KEY_VOLUMEDOWN:
 			priv->code = KEY_DOWN;
-			uc_plat->label = "Volume Down";
 			break;
 		case KEY_VOLUMEUP:
 			priv->code = KEY_UP;
-			uc_plat->label = "Volume Up";
 			break;
 		}
 	}
@@ -184,6 +182,7 @@ static int button_qcom_pmic_bind(struct udevice *parent)
 		const struct qcom_pmic_btn_data *btn_data;
 		struct button_uc_plat *uc_plat;
 		const char *label;
+		u32 code;
 
 		if (!ofnode_is_enabled(node))
 			continue;
@@ -205,6 +204,16 @@ static int button_qcom_pmic_bind(struct udevice *parent)
 		}
 		uc_plat = dev_get_uclass_plat(dev);
 		uc_plat->label = btn_data->label;
+		if (!ofnode_read_u32(node, "linux,code", &code)) {
+			switch (code) {
+			case KEY_VOLUMEDOWN:
+				uc_plat->label = "Volume Down";
+				break;
+			case KEY_VOLUMEUP:
+				uc_plat->label = "Volume Up";
+				break;
+			}
+		}
 	}
 
 	return 0;

-- 
2.56.1


