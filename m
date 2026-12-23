Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F22E606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zKYkZkpK;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QcucaXTg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D8F6360B43;
	Wed, 23 Dec 2026 14:12:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mMlp7YTYOskI; Wed, 23 Dec 2026 14:12:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3FB4C60B29
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035126;
	b=KW92jFeo6G3k/Lu54oPqBZdWvuULo3W7E/Y5lfl00rFAo9tdJUR+75SX2tLOLIpNRfE6
	 brYgw5nHie0ReRwXnKELtgk28A7hFD5wfGc9WTqMUbm+ZgI2boVb93z3isaOsKXkyDd6R
	 AuocoaYpWLxAsvkc146y1bAWIBe3VwjNV3mjTaDSRnZf+iJeQIEW3uZPRdyIDjtN6/ziM
	 WsBd9P/zJMevs7Hl9Tlewp6E5NL4iU0OZh5fygrIc30uSyrKA32aKIW4BBIEh7fe2jnHN
	 GC3mS1lt7ZGfm30kwsEajeayMDB4CL/aAVliIP5Tqt84lAW4i/e7pGjpdDbMeak36iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Qq6dqJtj23ZTCq+TshVTAjfmmWjBJ/z3D2oLxMIlf3Y=;
	b=YeCCMvaYNnstuF/Sl5uH3gf5BOtJsFlNxq0Ss2urCEr36qOPAo5EP0S+ia7tFKhufCY9
	 7iUP0Vqi8sOM+lKf8WpUIUAy6kYckSgZd3UHTb6G7LJAl+KVCilXkYqT3K3SWoTkfr4pa
	 aKJdiEbNZRG2ur4q3Quq4+fV33xjr3GUN2uOFd/EL4pxyW/wsUhJVNZh1P7/wzgJjPi9u
	 0YkKDTMBv6XY/XfcuwUfq6nDqt98BPW8BDLZVFrSwt51aWRKtkhvusBdU9L146Pb6//lT
	 pVctlepuyMNgcx+4t+h3lRiNlK7Wd8kIiYEwREYyJIc9GmGzBRZ9b9oJzGtEMJlMdng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035126;
	bh=Qq6dqJtj23ZTCq+TshVTAjfmmWjBJ/z3D2oLxMIlf3Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zKYkZkpKZQYw29f+s46T3U9QIDiYxzL/dcT5W3E+6gT+0tUJ+TMYhVLukHmJoE8nR
	 zNuo6acpc2WI05pKDVyLsmCJGfrFFPZYGm6nG5HPu5pkQ6d7MdF4WY8PRc5XsSD4pm
	 haQMiXU4hLvSgmYM8Nglyqcpfr8fWnRVR0gF97KKdz9ANAqIWIYW1hDpfVvfpM7II8
	 +TLuW6P8op9m/GK83sLq3JBJAVa0N6mx/QyFwcLVbirrrW56zR+24qfCoB4gHheDlg
	 Q/+0ugr8jbhYftmBUHZmCtzuWXpHlSYoya31CvFkk+JkcbOiz4RzpA8kusCuxAP5kX
	 CtcSM2bUJuMkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FB4C60B29;
	Wed, 23 Dec 2026 14:12:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DF4E81A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:12:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D111340B2E
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:12:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RvVujjHNjHfI for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:12:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D0D7640B2A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=QcucaXTg
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D0D7640B2A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:12:02 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4efa6ffc0efso1388462f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798035120; x=1798639920;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Qq6dqJtj23ZTCq+TshVTAjfmmWjBJ/z3D2oLxMIlf3Y=;
 b=QcucaXTgBxdBSX8oqgcRXD6lbVijKmOoSAzGrAlwewjUgsAkWe9rvpxIIPHxaJLVWx
 2oCFGnFR8sVejJ+rkpEylj9yIfY3KG71hcnjdkfGSKFsVFZL46tznWxErEs0d3aT5Dqj
 PgYpSIu+wM7Ii4JlqbgCL0R4fbLMNmvl+0SSiPohtSe8QVVlgKoGHJREsgi4PxE/N0WK
 uTUAWH+83cG/y1QVW+acQu76j1oGqw85YEGsEQF4SUCHaWnPYfCl4kB4eExPnhy2cHZQ
 bb6z6i3Gq7Ouc1t2Je2FeiBZzyluKHAZPx8LiY3BTKzwfipDAc/78pU2C5kClVzWnvLe
 iGbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798035120; x=1798639920;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qq6dqJtj23ZTCq+TshVTAjfmmWjBJ/z3D2oLxMIlf3Y=;
 b=hsZXjpEKNXjWW8j7HFSPfrgwR0KIn7aggVW9x5CIMFgG1JEWvW8a7mJakPoqUcKlaz
 2Moc6NlYK+eBWFthlQ4l7PUG89PUlzUcCXrTLN/6plVwpyiYnRM7w36rS3yeMZkYQsxq
 m2Og4vY8hld5mzmwts4qvqGCtbjbIPw0ETnoNRaS6uynxE5qkiGbT/26ml98oNkyt95E
 NRLXw2uxoex5f5hyWs1Oh812IYngnRyIK1J2IkM6F1V2MDRSxkUAggxmkJ1rQ4DWkYwH
 nGV6+pnNdeDk1zp+LaWmprUaPCgqI40mTilfZlqM+KWQ5AMPyhcm6qJh0rorUkV8jHzW
 BMTw==
X-Forwarded-Encrypted: i=1;
 AL+hErGqXtB3FIRrupdUBM01/LG8MB64iBJyya7sMzy90HBRr3W+vN2Ur5pUmz+LZZ3OmpSPJGWhMMI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGlT8Xm0tO7dlGGlnTEZD5EvGHP02e/cGd78yVhuw1qOxCZOGdo
 GxTMuiLr+pbpgrtFuiqaaOxubdTfhzCypFxmuZ72Hh3PyogjQ4vR1lrkyu3B33AEyZs=
X-Gm-Gg: AZFdTZdcaA7x1fIuFp6gZ68ozWABuh+jSD+Otj0b3o8Pl8fUcqyb32D0yD8nKXW8KFy
 AJwBADMLmu5LZYSss14rVDa21jHO5KyQ3XP0ER1uyurSvLGSDIX10jjmbJ7sKpkk19x/F6KRvIj
 LQetnDrZXSdpGmAPcRd2QTJ7k8BQHxfPEMzAf/66D5UfZRabUqmNwh+dz8NIViRc7teZ5mv8fIw
 1+Q9cH5DbySp8N7ti+MgwGt2orx+f885yqRYtsvEE5ntsTMF9340oaCQ0xE79SqDbxSAiZkSm2w
 E7s2eMXqvJfUwo1N2ZnhkwsqlWe9Vcju4B/zKdsWoLSgJji6W4wg8MsWZ+1bGRIUir5YBoa26Wt
 9rx53Xe2zaW1W27a77GcjwSS3SFVUZxPrguhtBpNptFZTZhkQlhzaC1wEcLRKKyJdMrdjbrSpAn
 qyqkb84Q44o4zAkz3N0n55W6exoJSRCHhgwQJag4yT8wub6boH+4jTG/qh/CuEqNDxJIOL9/20i
 W6xaVxTX7Rd19oPIPwCHZ5bHCvYkFKBOSO+61+RjJSxCODXSNq6B6rtF/XHlaiyCZMChqFDdbDB
 RsjaSxvo5vKicViXpzGSdaTeFYb2bfRzBOaclA6XvGrNIJxpNv2OVQqJxmgfTYWrpDvC5S+Zxah
 n/G4oyPN3M4W1rhpQC53CnHGXokjxJ8P0o1hhk7WyvEKJQXZp1qfilowGH46F3Ux97z8uvHNKyG
 bDhxMgdfX8qws=
X-Received: by 2002:a05:6000:2109:b0:4f1:490f:d653 with SMTP id
 ffacd0b85a97d-4f1490fd7a1mr2533825f8f.12.1798035120616; 
 Wed, 23 Dec 2026 06:12:00 -0800 (PST)
Received: from ?IPV6:2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb?
 (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm9716944f8f.10.2026.12.23.06.12.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 06:12:00 -0800 (PST)
Message-ID: <17ae8cbf-8a36-4c9d-8dd1-acb0498d2fb1@baylibre.com>
Date: Wed, 23 Dec 2026 15:12:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/8] env: flash: Define env_ptr in every build
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-2-65d35a7f7e67@baylibre.com>
 <f7cfa792-2ce1-49cd-8a2c-0df9d80a9f26@mailbox.org>
Content-Language: en-US, fr
From: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Autocrypt: addr=clegoffic@baylibre.com; keydata=
 xjMEafx9bxYJKwYBBAHaRw8BAQdAtc85GIwDXLz0rh9thWXC80Lji0otVDVncXT4qaS4j1fN
 K0Nsw6ltZW50IExlIEdvZmZpYyA8Y2xlZ29mZmljQGJheWxpYnJlLmNvbT7ClgQTFgoAPhYh
 BJjMiHuM4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsDBQkJZgGABQsJCAcCBhUKCQgLAgQWAgMB
 Ah4BAheAAAoJEH6EW4KtCh6Tt+sA/jVC35rY1npFlOy7YnncTdrID8Qf855JA78IzXgvzpGp
 AP9FkuuT80m66PP3DvgYX9kVnG17mSDKO0+v2W18v6ZgCM44BGn8fW8SCisGAQQBl1UBBQEB
 B0DMwF4u//aQyzsFlO8rPJ/cqsAuPH80IeIA3HOEo5mlVgMBCAfCfgQYFgoAJhYhBJjMiHuM
 4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsMBQkJZgGAAAoJEH6EW4KtCh6TdSgBAMDS0MiWCivt
 LjzZc9bs+P/xdXywUjDKq3lpQGJ6vZ0GAP9vI6DnN7vwVK6jt6/+0aBGkog5Ura9+WwRFEdM
 vLfPDQ==
In-Reply-To: <f7cfa792-2ce1-49cd-8a2c-0df9d80a9f26@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 4:49 PM, Marek Vasut wrote:
> On 12/18/26 10:47 AM, Clément Le Goffic wrote:
>> env_ptr is defined under an #if that lists its users.
>> The redundant save stops using it once it moves to a shared helper, which
>> would change that condition again.
> 
> Can this be wrapped into some later commit instead ?

Yes it can be fold in patch 4 but the diff is already big and you requested to split it.
I'll keep it as a separate patch, and will likely split patch 4 as you requested.

Thanks
