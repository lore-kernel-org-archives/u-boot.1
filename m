Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E5D606A327
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 03:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nvAYsTEk;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FgbuOsv8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8022F80F87;
	Tue,  1 Dec 2026 03:27:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id brktLgQcGZkN; Tue,  1 Dec 2026 03:27:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8451380F83
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796095623;
	b=peN7a/lvgxYtbhcaOgs3ocMtuKPV8KV1Ody0pwfj+gEsYKBRhWh2Y/NDwRjwThN0LGyk
	 bApsdqwXArDMzZMb4MRFo5rjneICWxXVs5bOMJxolgWaEkuNqtEmMSH3Hm4oYJ4Knl116
	 lBYgn8AKyUQorZa9oL6hnSFqi9V/oEorFhmCmK1ra7a+ryT3VFa//nV41gEzoimN1jpHU
	 Ln9fbt71sz6u9sKFH88MbaqX90wFosgm2wSLoT3crHfjNZ58kcfX93ApzZPtCxVReswUy
	 p772yS9Q/XqB2aoozHmoMGUpppzF1UkbAySsqJhEBBx9Su/b9CCfgfiy3SK3cZ9E9RQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796095623;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LJTDKBgD2D7XPlLSZf30U5rgHy4GsanaREcK7rdlldY=;
	b=e8NDhsi+OAzrDPNJHO3xOyuXw8eR1oRttRG93qCG0Th6lvgPh/6Si31ud9+U0U7yZ2N+
	 sDoQN7mkwBrmd3urtv7g9RyEG+QnaM2nKDyhRVjMkLV8waPMzuRyQmKwf/LOclyxt7sUj
	 77mwqhR8pzLejPvoatfGqn3dFGgJF6mL3QWOstqR/YMUwL27bjd4sGAo7O3RXzwy4moma
	 mhYlXgzokFeWiOslxcoLJ4z17MNl0RAw7bZDrH/jwL/jLZ67RavWImJMm6YZ9dP5j6vYe
	 h8lw0kIbk7c9PYEWcVaIW31JRan6dgmjK39KBzi7Njo9n1n2/Vj/VIsZJb6E8UI2gRA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FgbuOsv8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796095623;
	bh=LJTDKBgD2D7XPlLSZf30U5rgHy4GsanaREcK7rdlldY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nvAYsTEk6i9j50W7rY+CEtxNTcII/de9xj71zqfpdNdhsULwbP0WB60Hqg3t4YICp
	 /pDbh/TCrx/RKDXerVjwVGoC1KGD6viJguGSpTw6+nrrtb/uDm079w08jqL/IZ9Bl7
	 ENIEKWZ5F+XwV8VwZKrIidcdlRGhHvzVprdJ/5C9T/TPXBjDjvtfwKbvHNcgJQWVGI
	 MSE0x/i2kZO+Dbl15XauUHl8S/Dc0n8YQMx7puWJmkn0ZL6ixtmbkOqa3q0Y67C/nN
	 01T131Aq4yLfolWk62ynWyu1u2sKyptu+tk51UFAHQuAIIQsVV/F3YA3WXta09DBV1
	 N6FJ0ql/w2v2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8451380F83;
	Tue,  1 Dec 2026 03:27:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D67EED1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:27:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C802280F83
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:27:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T0WtOBLNhGFG for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 03:27:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 781CF80F82
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=FgbuOsv8
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 781CF80F82
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:26:59 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-6d68de53053so8686336eaf.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796095619; x=1796700419;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LJTDKBgD2D7XPlLSZf30U5rgHy4GsanaREcK7rdlldY=;
 b=FgbuOsv8O01n0EmkoV48foykNr2sfuTzeVVEeTGgJI1MaEhlC8nSNW47gEWtyXJ5QX
 3jU5id2yYZEjzo8gd02i6nXduBTxu6kIYjKHxqNdAM/7uWWZosE/g92+jrm59V5zxfrF
 bJX70AGtojfV1Clh+qY2tlOohbKtLgWjZ7j0zVpVXyp/9Uhr+xKTxywiZyMtD0ClQshv
 m6ya9RFJyXXCHLuSx7s4+IrtvYwRS0MWBGCMB3EXy1M2U4dbfQHiQT159eBL6/UKkZT0
 +bZHRirHS/8zEinwKZSf90i80w84HqInrR6qkB2n4VllCALZAGDIFNq//Etp0CHU3mUL
 ThBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796095619; x=1796700419;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LJTDKBgD2D7XPlLSZf30U5rgHy4GsanaREcK7rdlldY=;
 b=MwMOYW6aiarMiS9lQXI6I/I+OnJM2u/NCfy4V+cD83cE4+mGmURxVzmCJqZuTHe0ix
 FR0W8PsUDshbjl50GVztKNCMuZTwfwb//idcIe/VXmPJnGgFIHfgGb8sVn3Da967sDOy
 3aLy64eyIm+AGZ3WfnLrdq6ufguDL17vPbX7VXSjbixNybnda7OkOydmzJV6jIf5CzgW
 ZmXX1EeR/PFSWqB7GHFcPLdwfl1SoB4FeSj6OdvqerXy55LgQyS87E4+bgclfZqRTzm4
 sjp8HD5NFs2hdji8Gljm1uEw9f0P5n5NotRVI4nEXOMRL7Cv371AEDhgQK5mNYGaMXOp
 gl6g==
X-Gm-Message-State: APuU4Z8OBS5aqGsBybqrg8O6p/DpvIzfR5iMMswVvqEC1BIO2iwpxSP/
 lLcINEYr01CgjvIyC0vL1oJmTtguDZ6jsbVWGgzx1DKp6POAT9jD8ysCzt2QPtP+LxT52fvxT6v
 FTi/0
X-Gm-Gg: AZFdTZdggxJ70+iATAVVj0PZDDDQ4DTFrArTb6T567aWsYeFO9Fi7XUjH3nVnjrzimx
 BBvpJccDnJ+ejX/VnSzvlzrsYnmnSCyLeRGqf6hUW2Zcdd8ZWPp+WsmhKuVhtUtu5jcPHHYAkeL
 BScIisj/a3GTprv1g2sgsSTbHVrd2TkpOIcjc3iI7viw8bA4ATXr0/mUecVMZpdtZ6eeHlTeQhm
 ATfWU2p3HsOU7TeREwtB2y2QPvLaUTqhtjvnSWH86AsANc7caQ7Zj4CZzpFUOQdZ9MDzVjbXS4Z
 xYk1ICDwxt3zMEVO0Umjoee2WuYoo/SEH0wVBcgdQI/8qHXATzIfSzkuLNQNUX+TYazKVJpQgGA
 VQbRkfGXqn+b33vxE3mRVkCRDMhRAo/W0PUjII7HTN5xA712dDNibXjH0Dc039lNrPT9G5qfzP6
 EZWPWwNAthc0tmZJaceWrRb7Qu1YWsWOhqL+8220pFb2t6vFvGo9Uewd5w7CS9g+bvBTWEDc4j6
 6a+cKolaM64ulqLYkjP/FqEC1P8HMHvwTYdclz6uSi7jnlQ1PRSvE8bTpKSdLcKwznEwEJlpDlT
 Axqi2LxQE3zG02spfDCseyVkEVLc3zm+02c=
X-Received: by 2002:a05:6820:1ca9:b0:71a:e74b:f982 with SMTP id
 006d021491bc7-71b3942e146mr31259994eaf.16.1796095618702; 
 Mon, 30 Nov 2026 19:26:58 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:3038:df91:49f6:9bfe])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b380b6f82sm22067698eaf.10.2026.11.30.19.26.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 19:26:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/1] binman: pre_load: add sign-size parameter for
 partial image signing
From: David Lechner <dlechner@baylibre.com>
To: Paul HENRYS <paul.henrys_ext@softathome.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com, 
 alpernebiyasak@gmail.com, philippe.reynes@softathome.com
In-Reply-To: <20261123113502.1241900-1-paul.henrys_ext@softathome.com>
References: <20261120162440.GF3176972@bill-the-cat>
 <20261123113502.1241900-1-paul.henrys_ext@softathome.com>
Date: Mon, 30 Nov 2026 21:26:45 -0600
Message-Id: <179609560520.3054856.8094133256197665086.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7863; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=gS8EsHyGdSV6B59w1vaqJlIgD2PUd71Lk3sgmrXmexQ=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrDj54z01F18fJ0+/Ih3s4wyR/Jm7lEt7O7qZkd
 uXnIbNnYz2JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw4+eBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/Avt4IAKCfpK50+FW8OtM7tyynW6oHWdcZU3CCuoaTRQD
 iIUPEzT/nWxemFHl9BtnuKH8HYvl/Bsp5Ag9Hh8FE22gk7Y+qtvrqJbUiieQA8FSMY09GNk+7GT
 FP4raLYwT5OBnRRRzjqHZ/dY2AUut70Lf1dnzFHFkpsKtJVmlajWoXhiYwOaK7GNdwJG6fRm8xu
 c5bznQKJtHi+6U6yvwCqn5Nq9mdaRqTgFJeiI7G3josxmj9PoVxAbrHemmrWoJoKXxKM7HZbEdY
 YDLOqEdzpbi2JZovbEzIgtLFicAIarQPlKqauGP13c+3ncJEgWFeTPfHu5VW6wpiIkR/y6bHnTi
 akmE=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add an optional sign-size property to the pre-load entry type, allowing
> users to sign only a leading portion of the image rather than the whole
> thing. When set, only the first sign-size bytes are hashed and the
> image_size field in the pre-load header is set accordingly.
> 
> This modification is particularly useful when signing FIT images whose
> data are stored externally to the FIT and hashes are already
> calculated and stored in the FIT header.

Looking at the big picture, I'm wondering if sign-size is the best approach here.
It seems like a number that would need to be calculated at build time rather
than being a fixed number that never changes. Otherwise it seems like someone
might forget to change this when the image size changes and end up with a
security hole because part of the FIT image would no longer be signed.

If the point is to not sign external data, maybe we could have a flag instead
e.g. `only-sign-fit-tree` that indicates only the FIT tree should be signed and
not the external data, and we could use that to set sign_size accordingly.

> 
> Signed-off-by: Paul HENRYS <paul.henrys_ext@softathome.com>
> ---
> Changes for v2:
> - Refactore the code and only use self.sign_size
> - Rewrite lengthy AI comments
> 
>  tools/binman/etype/pre_load.py                | 20 ++++++---
>  tools/binman/ftest.py                         | 41 +++++++++++++++++++
>  .../pre_load_ecdsa_sign_size_too_large.dts    | 23 +++++++++++
>  .../pre_load_rsa_sign_size_too_large.dts      | 23 +++++++++++
>  .../test/security/pre_load_sign_size.dts      | 23 +++++++++++
>  5 files changed, 124 insertions(+), 6 deletions(-)
>  create mode 100644 tools/binman/test/security/pre_load_ecdsa_sign_size_too_large.dts
>  create mode 100644 tools/binman/test/security/pre_load_rsa_sign_size_too_large.dts
>  create mode 100644 tools/binman/test/security/pre_load_sign_size.dts
>
> diff --git a/tools/binman/etype/pre_load.py b/tools/binman/etype/pre_load.py
> index 7890c1c62a8..8d4442a38f5 100644
> --- a/tools/binman/etype/pre_load.py
> +++ b/tools/binman/etype/pre_load.py
> @@ -53,6 +53,7 @@ class Entry_pre_load(Entry_collection):
>          - key-name: Filename of the private key to sign
>          - header-size: Total size of the header
>          - version: Version of the header
> +        - sign-size: Number of bytes of the image to sign (optional).
>  
>      This entry creates a pre-load header that contains a global
>      image signature.
> @@ -86,6 +87,7 @@ class Entry_pre_load(Entry_collection):
>          self.key_name = fdt_util.GetString(self._node, 'key-name')
>          self.header_size = fdt_util.GetInt(self._node, 'header-size')
>          self.version = fdt_util.GetInt(self._node, 'version')
> +        self.sign_size = fdt_util.GetInt(self._node, 'sign-size', 0)

I would suggest to use None as the default value (which is already the default
if the arg is omitted). It will be more obvious that it means the optional
property was not provided rather than letting readers try to figure out what 0
means.

>  
>      def ReadNode(self):
>          super().ReadNode()
> @@ -106,9 +108,12 @@ class Entry_pre_load(Entry_collection):
>          if key.size_in_bytes() != RSAS[sign_name]:
>              self.Raise("The key " + self.key_name + " doesn't have the expected size")
>  
> -        # Compute the hash
> +        # Compute the hash (over the full image or only the first sign_size bytes)
> +        self.sign_size = self.sign_size if self.sign_size else len(self.image)

We should not write over self.sign_size here. ProcessContents() runs multiple
times in which it is possible for len(self.image) to change. Can just use a
local variable.

> +        if self.sign_size < 0 or self.sign_size > len(self.image):
> +            self.Raise(f"sign-size {self.sign_size} is invalid: must be between 0 and {len(self.image)}")
>          hash_image = SHAS[hash_name].new()
> -        hash_image.update(self.image)
> +        hash_image.update(self.image[:self.sign_size])
>  
>          # Compute the signature
>          if padding_name is None:
> @@ -132,7 +137,7 @@ class Entry_pre_load(Entry_collection):
>  
>          version = self.version
>          header_size = self.header_size
> -        image_size = len(self.image)
> +        image_size = self.sign_size
>          ofs_img_sig = 64 + len(sig)
>          flags = 0
>          reserved0 = 0
> @@ -164,9 +169,12 @@ class Entry_pre_load(Entry_collection):
>          if key.pointQ.size_in_bytes() * 2 != ECDSAS[sign_name]:
>              self.Raise("The key " + self.key_name + " doesn't have the expected size")
>  
> -        # Compute the hash
> +        # Compute the hash (over the full image or only the first sign_size bytes)
> +        self.sign_size = self.sign_size if self.sign_size else len(self.image)
> +        if self.sign_size < 0 or self.sign_size > len(self.image):

And I think we can do this check once in _CreateHeader() rather than duplicating
here and above.

And I think GetInt() only returns unsigned, so we don't need to check for < 0.

> +            self.Raise(f"sign-size {self.sign_size} is invalid: must be between 1 and {len(self.image)}")
>          hash_image = SHAS[hash_name].new()
> -        hash_image.update(self.image)
> +        hash_image.update(self.image[:self.sign_size])
>  
>          # Compute the signature
>          signer = DSS.new(key, 'fips-186-3')


...

> diff --git a/tools/binman/test/security/pre_load_ecdsa_sign_size_too_large.dts b/tools/binman/test/security/pre_load_ecdsa_sign_size_too_large.dts
> new file mode 100644
> index 00000000000..aefcf287104
> --- /dev/null
> +++ b/tools/binman/test/security/pre_load_ecdsa_sign_size_too_large.dts
> @@ -0,0 +1,23 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +
> +/dts-v1/;
> +
> +/ {
> +	#address-cells = <1>;
> +	#size-cells = <1>;
> +
> +	binman {
> +		pre-load {
> +			content = <&image>;
> +			algo-name = "sha256,ecdsa521";
> +			key-name = "ecdsa521.pem";
> +			header-size = <4096>;
> +			version = <0x11223344>;
> +			sign-size = <8>;

Should we make the test more realistic by using a sign-size that matches the
actual size of the image?

> +		};
> +
> +		image: blob-ext {
> +			filename = "refcode.bin";
> +		};
> +	};
> +};
> diff --git a/tools/binman/test/security/pre_load_rsa_sign_size_too_large.dts b/tools/binman/test/security/pre_load_rsa_sign_size_too_large.dts
> new file mode 100644
> index 00000000000..5b547c09aa6
> --- /dev/null
> +++ b/tools/binman/test/security/pre_load_rsa_sign_size_too_large.dts
> @@ -0,0 +1,23 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +
> +/dts-v1/;
> +
> +/ {
> +	#address-cells = <1>;
> +	#size-cells = <1>;
> +
> +	binman {
> +		pre-load {
> +			content = <&image>;
> +			 algo-name = "sha256,rsa2048";
> +			 key-name = "dev.key";
> +			 header-size = <4096>;
> +			 version = <0x11223344>;
> +			 sign-size = <8>;

nit: remove the extra leading spaces

> +		};
> +
> +		image: blob-ext {
> +			filename = "refcode.bin";
> +		};
> +	};
> +};
> diff --git a/tools/binman/test/security/pre_load_sign_size.dts b/tools/binman/test/security/pre_load_sign_size.dts
> new file mode 100644
> index 00000000000..fb99349323a
> --- /dev/null
> +++ b/tools/binman/test/security/pre_load_sign_size.dts
> @@ -0,0 +1,23 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +
> +/dts-v1/;
> +
> +/ {
> +	#address-cells = <1>;
> +	#size-cells = <1>;
> +
> +	binman {
> +		pre-load {
> +			content = <&image>;
> +			 algo-name = "sha256,rsa2048";
> +			 key-name = "dev.key";
> +			 header-size = <4096>;
> +			 version = <0x11223344>;
> +			 sign-size = <4>;

ditto

-- 
David Lechner <dlechner@baylibre.com>
