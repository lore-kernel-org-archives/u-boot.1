Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F399606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wqpls5s0;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KK//4PIb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 041E9808BB;
	Mon, 21 Dec 2026 14:46:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s0GCM0kHQskd; Mon, 21 Dec 2026 14:46:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F68A802C1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797864394;
	b=rgZfaFsO0Yc2B7R9VXh4xiFE1i3WQHlpASPaI6Sec4fwpQJnAaVmERiHtDazGwels3a+
	 DX5pCphziRJIHt6IFHY3jgqFd4n4fXRrGcypS/QPqHIvj+/OyM1s+uRfrkCeWzY+d5Ox7
	 ylG3XGX8tPpGdQ3A9Rs43q2dqzUyGkx29Kljtkn7eKpuVC3wsbyQqNadtLu9Wn4tNbnxt
	 dhmv7aBWh4Ig+L02lRJCNFRb2+07s7n1ld25Y9GJmbw77Oi30aqgK//oRKtr1H7Aazj89
	 8S2py2LA5lweA5O4Ltt7fL6VnF6exSqzqOK1WpI3IJD9B9YTNGfLMVxuTKNRna/A0Kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797864394;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=R+ult9LEUKkolorWxng17wY7AnjvJRqcXVfQgmfubuY=;
	b=NZrrYlnkcWPs5t2Gl6VyaFI2mgoyJb48nsP0K/vJBoPbB8xxg2DsHQqROMh+Ep0jzKXn
	 tR9r7P1z80krLL7vJYt3qWi4wXcLRw+sTvsc8vTST9QyDEHUvABLhoF2nfOAeq9gvmpds
	 vdD+H9k1T0wHF5GTNPt6mNKOcPeGkFc375WLQSyYuGSwClPesPUI96AEXcoGyd2fCyOog
	 vUJ85pfgg2FI/e/Z/H5Y+WFZc4k4huL+0/5Ri7gKSl+jSikscFs52onA6V+lL+kjATAD6
	 4t3+Yjp6cxualpzt0EMriK0QMVI42X+zVAK5wWRFZoFUm5VyboYbbEC/vY+aiC09eUg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="KK//4PIb";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797864394;
	bh=R+ult9LEUKkolorWxng17wY7AnjvJRqcXVfQgmfubuY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wqpls5s09bk1C+hXH5s6Xi4W7SxQ9HGQlD/7NQC/DEZrVsU2Lw0v2PTLa3kkK0x5J
	 fr1iyJZR8HQQkAuqigIRlKxXZFmBSCwA55s0QLI7HVl4mrJ24h3NejEqrTuzqVNbpO
	 8qsKAJ7AP8SnzmfVrAjAsGpaqscZmenuXiUMQiyoi0twPAUa2GPvOZF1BIRlQegu/F
	 lZSFdjuM3Vd6lXlEfTaNqbLjf6Cr1V89zbKDeoOJZiRqUQWCzLrtNRHj4BQ6CgfsP+
	 3/vUFDtzQTHGrzyUgVZ1F/qtb5jQqRkZAu4e9DFsZ+lMmLezdRb5x4LNHJs91vUzOa
	 2Crmeko2xJN9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F68A802C1;
	Mon, 21 Dec 2026 14:46:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 51681330
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3709E80CCB
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 61X_wul6lryy for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 14:46:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0BBE780CCA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=KK//4PIb
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0BBE780CCA
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:31 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso10941285e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 06:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797864390; x=1798469190;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R+ult9LEUKkolorWxng17wY7AnjvJRqcXVfQgmfubuY=;
 b=KK//4PIbS5HUeWh+nN9IhzF9jYqCR46UNtrOl18pr4nr2jmZZ3srjimXywaTkz1apd
 oSzRzs6yvzQcem2w/xeynhRp000FkJ/B0T4pV08L8H1D5LLJIWTJsbTp+s7DeGv9aoQr
 LwqW0YDtuIR5NvK2GR3hl2cagAqepick1dUSSwvIRghsy9jGTsxgVSDyKfeLuO/hdd7K
 DjXSbc+8GHH+5MApEtWtjC0OWBYPkRQ8JwmSplVr1kQ5P6L5iF4NjQKo3q5iha+UAVSd
 D9ESXxqd5YOKsQQt7PdxZes7SzqUzaAursu627ISylHXKzOBUNBl2zatV5y+151GSK1Z
 CGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864390; x=1798469190;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R+ult9LEUKkolorWxng17wY7AnjvJRqcXVfQgmfubuY=;
 b=2xLH8B+lAvm7twCrI2iZJjq5TtzyUYa6CkiIxAENAvFtElTVpAn76Grp26Ax2RjRx+
 /CqFBvxcFZ9UoUPh47Kh7fY3s+q2zowoTcfRWco7vQcQabhB1agyN/Hzk6aF9NSeSrMw
 N2uiKFuAjroeE05eKlT3vneUPVCLKSo+YKeyIy26tG5kpl84H91y2C68+fXnVeHlOeGZ
 UhrayzOB2hpfxO+rkv3uPEQuTGj13vFU6283Suqgd85aJSkuzUe7lrtDiuweoaHv+usZ
 VQCAwZPiES5bwyyEgq7qp5PwmeQH3k2Xhl9Rk4ujE3zMGTBQWPzW3ZKr2QI61BpuAw9e
 72xw==
X-Forwarded-Encrypted: i=1;
 AL+hErHmXMHvrpw7xPwKe4WYzw6D61vLOmoqPqDDaQDf0KI3hP4BzXyVlFoBqBAhTKLqpLIIFuO4avM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uELgPAjRzmep5s2JjjaP6n1rV9hW8Vg8rKv5eJG2JAp9DT8NOoF
 C+NX0TXQ232xx+c3jxJILpUt8BAGSH5N9CFdBAPHLI6/ZBblFDrervwBhPK0sPhDl/g=
X-Gm-Gg: AZFdTZcVyjqFctEBoZ2zJ1HKphH8TZnoKvutpVsfWyfB/BVS9HhtkwsCJEKZi912e9l
 RiL5HXidycZOtGVaFWXN775vmLdUUH+tSIWG2bjgJDLGqLxv9/1XVpUUkvXduICAXZ8ApgSuCm4
 5pFr1tP1ixFRU5PR0odU40meMyhxEBdFeeNPOCGcmpFTq45L3sCUG6E6MgWJ/6oqf++gnroFFAu
 FXOHJuw+H4S0CnYUax3sa0GvAKXz9eJdfHMjcozbwkRUFpfKQNkpoNQcyJGfi7W2+8Pm8JbNAhd
 JPCQkjcnzyCgs1ZfF9ljf+r9OkEDV/YcCLXa6Zrsc9A5XJw0dt4Mx961e2Mog8oeisI4lryuCdr
 po5lLZ5ybSaOfCE5D0LVZ2xU+WgloQwMBz6liVU3dX5DsWnv7vY2UfD6zaIphGp25XYT5weX7oY
 y0PkwIOoGs7Ne+qO/5zrjhGeEvq5DMnePxDUOG+ZU1MF0m98b1AP8TJ5PIYQDAsw+F9f3NVSCNZ
 Y3EfTfv9ncm5wKoAjg7MpnXAnbEEYEJKHldxxNb06BKrgVW+fr+WdZAXigLl1de23CjhTJGF0eW
 r0hYu3MTc2nCb0INsJQn5Qa6Cey58APa2OO3FIuiY0SJ4wMyk94o/9NNJHhBIb0h2YazSMs=
X-Received: by 2002:a05:600d:13:b0:4bd:ca55:7187 with SMTP id
 5b1f17b1804b1-4bdca557379mr27009505e9.5.1797864389535; 
 Mon, 21 Dec 2026 06:46:29 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm259967035e9.2.2026.12.21.06.46.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:46:29 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: u-boot-amlogic@groups.io, Igor Velkov <iav@iav.lv>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
In-Reply-To: <20261115-b4-meson-scp-wol-v1-0-80c3e9f4deda@iav.lv>
References: <20261115-b4-meson-scp-wol-v1-0-80c3e9f4deda@iav.lv>
Subject: Re: [PATCH 0/3] arm: meson: odroid-c4/hc4: Wake-on-LAN from
 suspend
Message-Id: <179786438900.2264396.14602318099158222726.b4-ty@b4>
Date: Mon, 21 Dec 2026 15:46:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sun, 15 Nov 2026 03:50:29 +0000, Igor Velkov wrote:
> The BL301 that Hardkernel builds for ODROID-C4/HC4 wakes the board on
> the Ethernet PHY only after the AP has sent SCPI SET_USR_DATA for client
> 7 with a non-zero value. Neither mainline U-Boot nor Linux sends it, so
> a magic packet does not wake these boards from deep suspend.
> 
> This series sends 0 or 1 from the DTB fixup, following wakeup-source on
> the PHY node of the DTB the OS boots with [1].
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-amlogic (u-boot-amlogic-next)

[1/3] arm: meson: g12a: send SCPI user data to the SCP firmware
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-amlogic/-/commit/018eb4c401ee35e08565e265eb469689bb2deb0b
[2/3] board: amlogic: odroid-n2: tell BL301 whether to wake on LAN
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-amlogic/-/commit/8a5d746bc372a6656f34f8de3533b06f5acd6e58
[3/3] configs: odroid-c4, odroid-hc4: enable Wake-on-LAN from suspend
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-amlogic/-/commit/19eb32e83ca2c87988269e8ab2595ec4a3a206d2

-- 
Neil

